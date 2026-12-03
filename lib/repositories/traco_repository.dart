import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../constants.dart';
import '../database/database.dart';
import '../services/usuario_atual.dart';

class TracoRepository {
  final AppDatabase db;

  TracoRepository(this.db);

  // ===== CATÁLOGO DE TRAÇOS =====

  Future<List<Traco>> listarCatalogo() async {
    final consulta = db.select(db.tracos);
    consulta.where((t) => t.deletedAt.isNull());
    consulta.orderBy([(t) => OrderingTerm(expression: t.nome)]);
    return consulta.get();
  }

  Future<void> criar(String nome, String descricao, String efeito) async {
    await db
        .into(db.tracos)
        .insert(
          TracosCompanion.insert(
            id: const Uuid().v4(),
            nome: nome,
            descricao: Value(descricao),
            efeito: Value(efeito),
            userId: Value(idDoUsuarioAtual()),
            updatedAt: agoraUtc(),
            syncStatus: const Value(statusPendente),
          ),
        );
  }

  Future<void> editar(String id, String nome, String descricao, String efeito) async {
    final consulta = db.update(db.tracos);
    consulta.where((t) => t.id.equals(id));
    await consulta.write(
      TracosCompanion(
        nome: Value(nome),
        descricao: Value(descricao),
        efeito: Value(efeito),
        updatedAt: Value(agoraUtc()),
        syncStatus: const Value(statusPendente),
      ),
    );
  }

  // Exclui o traço do catálogo e também os vínculos dele com personagens.
  Future<void> excluir(String id) async {
    final agora = agoraUtc();
    await db.transaction(() async {
      final consultaTraco = db.update(db.tracos);
      consultaTraco.where((t) => t.id.equals(id));
      await consultaTraco.write(
        TracosCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value(statusPendente)),
      );

      final consultaVinculos = db.update(db.personagemTracos);
      consultaVinculos.where((v) => v.tracoId.equals(id) & v.deletedAt.isNull());
      await consultaVinculos.write(
        PersonagemTracosCompanion(
          deletedAt: Value(agora),
          updatedAt: Value(agora),
          syncStatus: const Value(statusPendente),
        ),
      );
    });
  }

  // ===== TRAÇOS DE UM PERSONAGEM (tabela associativa) =====

  // Busca os traços ligados ao personagem usando JOIN com a tabela associativa.
  Future<List<Traco>> listarDoPersonagem(String personagemId) async {
    final linhas = await db
        .customSelect(
          'SELECT t.* FROM tracos t '
          'INNER JOIN personagem_tracos pt ON pt.traco_id = t.id '
          'WHERE pt.personagem_id = ? '
          '  AND pt.deleted_at IS NULL '
          '  AND t.deleted_at IS NULL '
          'ORDER BY t.nome',
          variables: [Variable.withString(personagemId)],
          readsFrom: {db.tracos, db.personagemTracos},
        )
        .get();

    final tracos = <Traco>[];
    for (final linha in linhas) {
      tracos.add(db.tracos.map(linha.data));
    }
    return tracos;
  }

  // Liga um traço ao personagem.
  // Se o vínculo já existia (mesmo excluído antes), ele é reativado.
  Future<void> associar(String personagemId, String tracoId) async {
    await db
        .into(db.personagemTracos)
        .insertOnConflictUpdate(
          PersonagemTracosCompanion.insert(
            personagemId: personagemId,
            tracoId: tracoId,
            userId: Value(idDoUsuarioAtual()),
            updatedAt: agoraUtc(),
            deletedAt: const Value(null),
            syncStatus: const Value(statusPendente),
          ),
        );
  }

  // Remove o vínculo (exclusão lógica). O traço continua no catálogo.
  Future<void> desassociar(String personagemId, String tracoId) async {
    final agora = agoraUtc();
    final consulta = db.update(db.personagemTracos);
    consulta.where((v) => v.personagemId.equals(personagemId) & v.tracoId.equals(tracoId));
    await consulta.write(
      PersonagemTracosCompanion(
        deletedAt: Value(agora),
        updatedAt: Value(agora),
        syncStatus: const Value(statusPendente),
      ),
    );
  }
}
