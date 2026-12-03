import 'package:flutter_bloc/flutter_bloc.dart';

import '../database/database.dart';
import '../repositories/traco_repository.dart';

// ===== ESTADOS =====
abstract class TracoState {}

class TracoInicial extends TracoState {}

class TracoCarregando extends TracoState {}

class TracoCarregado extends TracoState {
  final List<Traco> tracos;
  TracoCarregado(this.tracos);
}

class TracoErro extends TracoState {
  final String mensagem;
  TracoErro(this.mensagem);
}

// ===== CUBIT DO CATÁLOGO DE TRAÇOS =====
class TracoCubit extends Cubit<TracoState> {
  final TracoRepository repository;

  TracoCubit(this.repository) : super(TracoInicial());

  Future<void> carregar() async {
    emit(TracoCarregando());
    try {
      final tracos = await repository.listarCatalogo();
      emit(TracoCarregado(tracos));
    } catch (erro) {
      emit(TracoErro('Erro ao carregar traços: $erro'));
    }
  }

  Future<void> salvar(String? id, String nome, String descricao, String efeito) async {
    try {
      if (id == null) {
        await repository.criar(nome.trim(), descricao.trim(), efeito.trim());
      } else {
        await repository.editar(id, nome.trim(), descricao.trim(), efeito.trim());
      }
      await carregar();
    } catch (erro) {
      emit(TracoErro('Erro ao salvar traço: $erro'));
    }
  }

  Future<void> excluir(String id) async {
    try {
      await repository.excluir(id);
      await carregar();
    } catch (erro) {
      emit(TracoErro('Erro ao excluir traço: $erro'));
    }
  }
}

// ===== CUBIT DOS TRAÇOS DE UM PERSONAGEM =====
// Usado na aba "Traços" da ficha. Reaproveita os mesmos estados do catálogo.
class TracosDoPersonagemCubit extends Cubit<TracoState> {
  final TracoRepository repository;
  final String personagemId;

  TracosDoPersonagemCubit(this.repository, this.personagemId) : super(TracoInicial());

  Future<void> carregar() async {
    emit(TracoCarregando());
    try {
      final tracos = await repository.listarDoPersonagem(personagemId);
      emit(TracoCarregado(tracos));
    } catch (erro) {
      emit(TracoErro('Erro ao carregar traços do personagem: $erro'));
    }
  }

  Future<void> associar(String tracoId) async {
    try {
      await repository.associar(personagemId, tracoId);
      await carregar();
    } catch (erro) {
      emit(TracoErro('Erro ao associar traço: $erro'));
    }
  }

  Future<void> desassociar(String tracoId) async {
    try {
      await repository.desassociar(personagemId, tracoId);
      await carregar();
    } catch (erro) {
      emit(TracoErro('Erro ao remover traço: $erro'));
    }
  }
}
