import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../constants.dart';
import '../database/database.dart';
import '../services/usuario_atual.dart';

class ItemRepository {
  final AppDatabase db;

  ItemRepository(this.db);

  // Inventário de um personagem.
  Future<List<Item>> listarDoPersonagem(String personagemId) async {
    final consulta = db.select(db.itens);
    consulta.where((i) => i.personagemId.equals(personagemId) & i.deletedAt.isNull());
    consulta.orderBy([(i) => OrderingTerm(expression: i.nome)]);
    return consulta.get();
  }

  Future<void> criar(String personagemId, String nome, int quantidade, String descricao, String? fotoPath) async {
    await db
        .into(db.itens)
        .insert(
          ItensCompanion.insert(
            id: const Uuid().v4(),
            personagemId: personagemId,
            nome: nome,
            quantidade: Value(quantidade),
            descricao: Value(descricao),
            fotoPath: Value(fotoPath),
            userId: Value(idDoUsuarioAtual()),
            updatedAt: agoraUtc(),
            syncStatus: const Value(statusPendente),
          ),
        );
  }

  Future<void> editar(Item antigo, String nome, int quantidade, String descricao, String? fotoPath) async {
    // Se a foto mudou, a URL antiga deixa de valer e a nova foto será enviada.
    String? fotoUrl = antigo.fotoUrl;
    if (fotoPath != antigo.fotoPath) {
      fotoUrl = null;
    }

    final consulta = db.update(db.itens);
    consulta.where((i) => i.id.equals(antigo.id));
    await consulta.write(
      ItensCompanion(
        nome: Value(nome),
        quantidade: Value(quantidade),
        descricao: Value(descricao),
        fotoPath: Value(fotoPath),
        fotoUrl: Value(fotoUrl),
        updatedAt: Value(agoraUtc()),
        syncStatus: const Value(statusPendente),
      ),
    );
  }

  // Altera somente a quantidade (botões + e -).
  Future<void> alterarQuantidade(String id, int novaQuantidade) async {
    final consulta = db.update(db.itens);
    consulta.where((i) => i.id.equals(id));
    await consulta.write(
      ItensCompanion(
        quantidade: Value(novaQuantidade),
        updatedAt: Value(agoraUtc()),
        syncStatus: const Value(statusPendente),
      ),
    );
  }

  Future<void> excluir(String id) async {
    final agora = agoraUtc();
    final consulta = db.update(db.itens);
    consulta.where((i) => i.id.equals(id));
    await consulta.write(
      ItensCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value(statusPendente)),
    );
  }
}
