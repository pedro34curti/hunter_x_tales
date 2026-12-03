import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/campanha_repository.dart';

// ===== ESTADOS =====
abstract class CampanhaState {}

class CampanhaInicial extends CampanhaState {}

class CampanhaCarregando extends CampanhaState {}

class CampanhaCarregada extends CampanhaState {
  final List<CampanhaComTotal> campanhas;
  CampanhaCarregada(this.campanhas);
}

class CampanhaErro extends CampanhaState {
  final String mensagem;
  CampanhaErro(this.mensagem);
}

// ===== CUBIT =====
// A tela chama os métodos do Cubit; o Cubit chama o repositório
// e emite um novo estado para a tela se redesenhar.
class CampanhaCubit extends Cubit<CampanhaState> {
  final CampanhaRepository repository;

  CampanhaCubit(this.repository) : super(CampanhaInicial());

  Future<void> carregar() async {
    emit(CampanhaCarregando());
    try {
      final campanhas = await repository.listar();
      emit(CampanhaCarregada(campanhas));
    } catch (erro) {
      emit(CampanhaErro('Erro ao carregar campanhas: $erro'));
    }
  }

  // Se id for null, cria uma nova campanha; senão, edita a existente.
  Future<void> salvar(String? id, String nome, String mestre, String descricao) async {
    try {
      if (id == null) {
        await repository.criar(nome.trim(), mestre.trim(), descricao.trim());
      } else {
        await repository.editar(id, nome.trim(), mestre.trim(), descricao.trim());
      }
      await carregar();
    } catch (erro) {
      emit(CampanhaErro('Erro ao salvar campanha: $erro'));
    }
  }

  Future<void> excluir(String id) async {
    try {
      await repository.excluir(id);
      await carregar();
    } catch (erro) {
      emit(CampanhaErro('Erro ao excluir campanha: $erro'));
    }
  }
}
