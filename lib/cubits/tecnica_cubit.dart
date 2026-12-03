import 'package:flutter_bloc/flutter_bloc.dart';

import '../database/database.dart';
import '../repositories/tecnica_repository.dart';

// ===== ESTADOS =====
abstract class TecnicaState {}

class TecnicaInicial extends TecnicaState {}

class TecnicaCarregando extends TecnicaState {}

class TecnicaCarregada extends TecnicaState {
  final List<TecnicaNen> tecnicas;
  TecnicaCarregada(this.tecnicas);
}

class TecnicaErro extends TecnicaState {
  final String mensagem;
  TecnicaErro(this.mensagem);
}

// ===== CUBIT =====
// Cada ficha cria o seu TecnicaCubit, ligado a um personagem.
class TecnicaCubit extends Cubit<TecnicaState> {
  final TecnicaRepository repository;
  final String personagemId;

  TecnicaCubit(this.repository, this.personagemId) : super(TecnicaInicial());

  Future<void> carregar() async {
    emit(TecnicaCarregando());
    try {
      final tecnicas = await repository.listarDoPersonagem(personagemId);
      emit(TecnicaCarregada(tecnicas));
    } catch (erro) {
      emit(TecnicaErro('Erro ao carregar técnicas: $erro'));
    }
  }

  Future<void> salvar(String? id, String nome, String descricao, int grau, int custo) async {
    // REGRA DE NEGÓCIO: o grau vai de 1 (Ruim) a 5 (Supremo) e o custo não é negativo.
    if (grau < 1 || grau > 5) {
      emit(TecnicaErro('O grau deve estar entre 1 e 5.'));
      return;
    }
    if (custo < 0) {
      emit(TecnicaErro('O custo não pode ser negativo.'));
      return;
    }

    try {
      if (id == null) {
        await repository.criar(personagemId, nome.trim(), descricao.trim(), grau, custo);
      } else {
        await repository.editar(id, nome.trim(), descricao.trim(), grau, custo);
      }
      await carregar();
    } catch (erro) {
      emit(TecnicaErro('Erro ao salvar técnica: $erro'));
    }
  }

  // Sobe um grau de proficiência (máximo: 5 - Supremo).
  Future<void> evoluirGrau(TecnicaNen tecnica) async {
    if (tecnica.grau >= 5) {
      return;
    }
    try {
      await repository.alterarGrau(tecnica.id, tecnica.grau + 1);
      await carregar();
    } catch (erro) {
      emit(TecnicaErro('Erro ao evoluir grau: $erro'));
    }
  }

  Future<void> excluir(String id) async {
    try {
      await repository.excluir(id);
      await carregar();
    } catch (erro) {
      emit(TecnicaErro('Erro ao excluir técnica: $erro'));
    }
  }
}
