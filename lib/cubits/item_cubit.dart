import 'package:flutter_bloc/flutter_bloc.dart';

import '../database/database.dart';
import '../repositories/item_repository.dart';

// ===== ESTADOS =====
abstract class ItemState {}

class ItemInicial extends ItemState {}

class ItemCarregando extends ItemState {}

class ItemCarregado extends ItemState {
  final List<Item> itens;
  ItemCarregado(this.itens);
}

class ItemErro extends ItemState {
  final String mensagem;
  ItemErro(this.mensagem);
}

// ===== CUBIT =====
// Inventário de um personagem.
class ItemCubit extends Cubit<ItemState> {
  final ItemRepository repository;
  final String personagemId;

  ItemCubit(this.repository, this.personagemId) : super(ItemInicial());

  Future<void> carregar() async {
    emit(ItemCarregando());
    try {
      final itens = await repository.listarDoPersonagem(personagemId);
      emit(ItemCarregado(itens));
    } catch (erro) {
      emit(ItemErro('Erro ao carregar inventário: $erro'));
    }
  }

  Future<void> salvar(Item? antigo, String nome, int quantidade, String descricao, String? fotoPath) async {
    // REGRA DE NEGÓCIO: quantidade não pode ser negativa.
    if (quantidade < 0) {
      emit(ItemErro('A quantidade não pode ser negativa.'));
      return;
    }
    try {
      if (antigo == null) {
        await repository.criar(personagemId, nome.trim(), quantidade, descricao.trim(), fotoPath);
      } else {
        await repository.editar(antigo, nome.trim(), quantidade, descricao.trim(), fotoPath);
      }
      await carregar();
    } catch (erro) {
      emit(ItemErro('Erro ao salvar item: $erro'));
    }
  }

  Future<void> aumentarQuantidade(Item item) async {
    try {
      await repository.alterarQuantidade(item.id, item.quantidade + 1);
      await carregar();
    } catch (erro) {
      emit(ItemErro('Erro ao alterar quantidade: $erro'));
    }
  }

  Future<void> diminuirQuantidade(Item item) async {
    if (item.quantidade <= 0) {
      return; // não deixa ficar negativo
    }
    try {
      await repository.alterarQuantidade(item.id, item.quantidade - 1);
      await carregar();
    } catch (erro) {
      emit(ItemErro('Erro ao alterar quantidade: $erro'));
    }
  }

  Future<void> excluir(String id) async {
    try {
      await repository.excluir(id);
      await carregar();
    } catch (erro) {
      emit(ItemErro('Erro ao excluir item: $erro'));
    }
  }
}
