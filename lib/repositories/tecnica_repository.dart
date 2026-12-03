import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../constants.dart';
import '../database/database.dart';
import '../services/usuario_atual.dart';

class TecnicaRepository {
  final AppDatabase db;

  TecnicaRepository(this.db);

  // Técnicas de um personagem (apenas as não excluídas).
  Future<List<TecnicaNen>> listarDoPersonagem(String personagemId) async {
    final consulta = db.select(db.tecnicasNen);
    consulta.where((t) => t.personagemId.equals(personagemId) & t.deletedAt.isNull());
    consulta.orderBy([(t) => OrderingTerm(expression: t.nome)]);
    return consulta.get();
  }

  Future<void> criar(String personagemId, String nome, String descricao, int grau, int custo) async {
    await db
        .into(db.tecnicasNen)
        .insert(
          TecnicasNenCompanion.insert(
            id: const Uuid().v4(),
            personagemId: personagemId,
            nome: nome,
            descricao: Value(descricao),
            grau: Value(grau),
            custo: Value(custo),
            userId: Value(idDoUsuarioAtual()),
            updatedAt: agoraUtc(),
            syncStatus: const Value(statusPendente),
          ),
        );
  }

  Future<void> editar(String id, String nome, String descricao, int grau, int custo) async {
    final consulta = db.update(db.tecnicasNen);
    consulta.where((t) => t.id.equals(id));
    await consulta.write(
      TecnicasNenCompanion(
        nome: Value(nome),
        descricao: Value(descricao),
        grau: Value(grau),
        custo: Value(custo),
        updatedAt: Value(agoraUtc()),
        syncStatus: const Value(statusPendente),
      ),
    );
  }

  // Altera somente o grau (usado no botão "evoluir grau").
  Future<void> alterarGrau(String id, int novoGrau) async {
    final consulta = db.update(db.tecnicasNen);
    consulta.where((t) => t.id.equals(id));
    await consulta.write(
      TecnicasNenCompanion(
        grau: Value(novoGrau),
        updatedAt: Value(agoraUtc()),
        syncStatus: const Value(statusPendente),
      ),
    );
  }

  Future<void> excluir(String id) async {
    final agora = agoraUtc();
    final consulta = db.update(db.tecnicasNen);
    consulta.where((t) => t.id.equals(id));
    await consulta.write(
      TecnicasNenCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value(statusPendente)),
    );
  }
}
