import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../constants.dart';
import '../database/database.dart';
import '../services/usuario_atual.dart';

// Campanha junto com a quantidade de personagens vinculados (usada na lista).
class CampanhaComTotal {
  final Campanha campanha;
  final int totalPersonagens;

  CampanhaComTotal(this.campanha, this.totalPersonagens);
}

// O repositório faz as operações no banco local (SQLite).
// Toda gravação marca o registro como "pendente" para ser enviado ao Supabase depois.
class CampanhaRepository {
  final AppDatabase db;

  CampanhaRepository(this.db);

  // Lista as campanhas não excluídas, com a contagem de personagens.
  Future<List<CampanhaComTotal>> listar() async {
    final linhas = await db
        .customSelect(
          'SELECT c.*, '
          '  (SELECT COUNT(*) FROM personagens p '
          '   WHERE p.campanha_id = c.id AND p.deleted_at IS NULL) AS total '
          'FROM campanhas c '
          'WHERE c.deleted_at IS NULL '
          'ORDER BY c.nome',
          readsFrom: {db.campanhas, db.personagens},
        )
        .get();

    final resultado = <CampanhaComTotal>[];
    for (final linha in linhas) {
      final campanha = db.campanhas.map(linha.data);
      final total = linha.read<int>('total');
      resultado.add(CampanhaComTotal(campanha, total));
    }
    return resultado;
  }

  Future<void> criar(String nome, String mestre, String descricao) async {
    await db
        .into(db.campanhas)
        .insert(
          CampanhasCompanion.insert(
            id: const Uuid().v4(),
            nome: nome,
            mestre: mestre,
            descricao: Value(descricao),
            userId: Value(idDoUsuarioAtual()),
            updatedAt: agoraUtc(),
            syncStatus: const Value(statusPendente),
          ),
        );
  }

  Future<void> editar(String id, String nome, String mestre, String descricao) async {
    final consulta = db.update(db.campanhas);
    consulta.where((c) => c.id.equals(id));
    await consulta.write(
      CampanhasCompanion(
        nome: Value(nome),
        mestre: Value(mestre),
        descricao: Value(descricao),
        updatedAt: Value(agoraUtc()),
        syncStatus: const Value(statusPendente),
      ),
    );
  }

  // Exclusão lógica: preenche deleted_at em vez de apagar a linha.
  // Assim a exclusão também pode ser enviada ao Supabase.
  Future<void> excluir(String id) async {
    final agora = agoraUtc();
    await db.transaction(() async {
      final consultaCampanha = db.update(db.campanhas);
      consultaCampanha.where((c) => c.id.equals(id));
      await consultaCampanha.write(
        CampanhasCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value(statusPendente)),
      );

      // Regra do documento: os personagens continuam existindo, só ficam sem campanha.
      final consultaPersonagens = db.update(db.personagens);
      consultaPersonagens.where((p) => p.campanhaId.equals(id));
      await consultaPersonagens.write(
        PersonagensCompanion(
          campanhaId: const Value(null),
          updatedAt: Value(agora),
          syncStatus: const Value(statusPendente),
        ),
      );
    });
  }
}
