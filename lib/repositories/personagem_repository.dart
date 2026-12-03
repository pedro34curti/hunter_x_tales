import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../constants.dart';
import '../database/database.dart';
import '../services/usuario_atual.dart';

class PersonagemRepository {
  final AppDatabase db;

  PersonagemRepository(this.db);

  // Lista personagens com filtros opcionais.
  // Se um filtro estiver vazio (ou null), ele é ignorado.
  Future<List<Personagem>> listar({String busca = '', String? campanhaId, String? tipoNen}) async {
    final consulta = db.select(db.personagens);
    consulta.where((p) => p.deletedAt.isNull());

    if (busca.isNotEmpty) {
      consulta.where((p) => p.nome.like('%$busca%'));
    }
    if (campanhaId != null) {
      consulta.where((p) => p.campanhaId.equals(campanhaId));
    }
    if (tipoNen != null) {
      consulta.where((p) => p.tipoNen.equals(tipoNen));
    }

    consulta.orderBy([(p) => OrderingTerm(expression: p.nome)]);
    return consulta.get();
  }

  Future<Personagem?> buscarPorId(String id) async {
    final consulta = db.select(db.personagens);
    consulta.where((p) => p.id.equals(id) & p.deletedAt.isNull());
    return consulta.getSingleOrNull();
  }

  // Cria o personagem e devolve o id gerado.
  Future<String> criar({
    required String nome,
    required String conceito,
    required String tipoNen,
    required String? campanhaId,
    required int atributo1,
    required int atributo2,
    required int atributo3,
    required int atributo4,
    required int pontosDesenvolvimento,
    required String? fotoPath,
  }) async {
    final id = const Uuid().v4();
    await db
        .into(db.personagens)
        .insert(
          PersonagensCompanion.insert(
            id: id,
            nome: nome,
            conceito: Value(conceito),
            tipoNen: tipoNen,
            campanhaId: Value(campanhaId),
            atributo1: Value(atributo1),
            atributo2: Value(atributo2),
            atributo3: Value(atributo3),
            atributo4: Value(atributo4),
            pontosDesenvolvimento: Value(pontosDesenvolvimento),
            fotoPath: Value(fotoPath),
            userId: Value(idDoUsuarioAtual()),
            updatedAt: agoraUtc(),
            syncStatus: const Value(statusPendente),
          ),
        );
    return id;
  }

  Future<void> editar({
    required Personagem antigo,
    required String nome,
    required String conceito,
    required String tipoNen,
    required String? campanhaId,
    required int atributo1,
    required int atributo2,
    required int atributo3,
    required int atributo4,
    required int pontosDesenvolvimento,
    required String? fotoPath,
  }) async {
    // Se a foto mudou, apagamos foto_url para que a nova foto seja enviada ao Storage.
    String? fotoUrl = antigo.fotoUrl;
    if (fotoPath != antigo.fotoPath) {
      fotoUrl = null;
    }

    final consulta = db.update(db.personagens);
    consulta.where((p) => p.id.equals(antigo.id));
    await consulta.write(
      PersonagensCompanion(
        nome: Value(nome),
        conceito: Value(conceito),
        tipoNen: Value(tipoNen),
        campanhaId: Value(campanhaId),
        atributo1: Value(atributo1),
        atributo2: Value(atributo2),
        atributo3: Value(atributo3),
        atributo4: Value(atributo4),
        pontosDesenvolvimento: Value(pontosDesenvolvimento),
        fotoPath: Value(fotoPath),
        fotoUrl: Value(fotoUrl),
        updatedAt: Value(agoraUtc()),
        syncStatus: const Value(statusPendente),
      ),
    );
  }

  // Exclui o personagem junto com suas técnicas, itens e vínculos com traços
  // (todos com exclusão lógica, para sincronizar depois).
  Future<void> excluir(String id) async {
    final agora = agoraUtc();
    await db.transaction(() async {
      final consultaPersonagem = db.update(db.personagens);
      consultaPersonagem.where((p) => p.id.equals(id));
      await consultaPersonagem.write(
        PersonagensCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value(statusPendente)),
      );

      final consultaTecnicas = db.update(db.tecnicasNen);
      consultaTecnicas.where((t) => t.personagemId.equals(id) & t.deletedAt.isNull());
      await consultaTecnicas.write(
        TecnicasNenCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value(statusPendente)),
      );

      final consultaItens = db.update(db.itens);
      consultaItens.where((i) => i.personagemId.equals(id) & i.deletedAt.isNull());
      await consultaItens.write(
        ItensCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value(statusPendente)),
      );

      final consultaVinculos = db.update(db.personagemTracos);
      consultaVinculos.where((v) => v.personagemId.equals(id) & v.deletedAt.isNull());
      await consultaVinculos.write(
        PersonagemTracosCompanion(
          deletedAt: Value(agora),
          updatedAt: Value(agora),
          syncStatus: const Value(statusPendente),
        ),
      );
    });
  }
}
