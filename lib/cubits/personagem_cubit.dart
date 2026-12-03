import 'package:flutter_bloc/flutter_bloc.dart';

import '../database/database.dart';
import '../repositories/personagem_repository.dart';

// ===== ESTADOS =====
abstract class PersonagemState {}

class PersonagemInicial extends PersonagemState {}

class PersonagemCarregando extends PersonagemState {}

class PersonagemCarregado extends PersonagemState {
  final List<Personagem> personagens;
  PersonagemCarregado(this.personagens);
}

class PersonagemErro extends PersonagemState {
  final String mensagem;
  PersonagemErro(this.mensagem);
}

// ===== CUBIT =====
class PersonagemCubit extends Cubit<PersonagemState> {
  final PersonagemRepository repository;

  // Filtros atuais da lista.
  String busca = '';
  String? filtroCampanhaId;
  String? filtroTipoNen;

  PersonagemCubit(this.repository, {String? campanhaId}) : super(PersonagemInicial()) {
    filtroCampanhaId = campanhaId;
  }

  Future<void> carregar() async {
    emit(PersonagemCarregando());
    try {
      final personagens = await repository.listar(busca: busca, campanhaId: filtroCampanhaId, tipoNen: filtroTipoNen);
      emit(PersonagemCarregado(personagens));
    } catch (erro) {
      emit(PersonagemErro('Erro ao carregar personagens: $erro'));
    }
  }

  Future<void> pesquisar(String texto) async {
    busca = texto.trim();
    await carregar();
  }

  Future<void> filtrarPorCampanha(String? campanhaId) async {
    filtroCampanhaId = campanhaId;
    await carregar();
  }

  Future<void> filtrarPorTipoNen(String? tipoNen) async {
    filtroTipoNen = tipoNen;
    await carregar();
  }

  Future<Personagem?> buscarPorId(String id) async {
    return repository.buscarPorId(id);
  }

  // REGRA DE NEGÓCIO: valida os números da ficha.
  // Os documentos do trabalho não trazem o limite de pontos do livro de regras,
  // então aqui só garantimos que nenhum valor seja negativo.
  // Quando tiverem a regra oficial, é só acrescentar aqui.
  String? validarPontos(List<int> atributos, int pontosDesenvolvimento) {
    for (final valor in atributos) {
      if (valor < 0) {
        return 'Os atributos não podem ser negativos.';
      }
    }
    if (pontosDesenvolvimento < 0) {
      return 'Os Pontos de Desenvolvimento não podem ser negativos.';
    }
    return null;
  }

  // Cria (antigo == null) ou edita um personagem.
  Future<void> salvar({
    required Personagem? antigo,
    required String nome,
    required String conceito,
    required String tipoNen,
    required String? campanhaId,
    required List<int> atributos,
    required int pontosDesenvolvimento,
    required String? fotoPath,
  }) async {
    try {
      if (antigo == null) {
        await repository.criar(
          nome: nome.trim(),
          conceito: conceito.trim(),
          tipoNen: tipoNen,
          campanhaId: campanhaId,
          atributo1: atributos[0],
          atributo2: atributos[1],
          atributo3: atributos[2],
          atributo4: atributos[3],
          pontosDesenvolvimento: pontosDesenvolvimento,
          fotoPath: fotoPath,
        );
      } else {
        await repository.editar(
          antigo: antigo,
          nome: nome.trim(),
          conceito: conceito.trim(),
          tipoNen: tipoNen,
          campanhaId: campanhaId,
          atributo1: atributos[0],
          atributo2: atributos[1],
          atributo3: atributos[2],
          atributo4: atributos[3],
          pontosDesenvolvimento: pontosDesenvolvimento,
          fotoPath: fotoPath,
        );
      }
      await carregar();
    } catch (erro) {
      emit(PersonagemErro('Erro ao salvar personagem: $erro'));
    }
  }

  Future<void> excluir(String id) async {
    try {
      await repository.excluir(id);
      await carregar();
    } catch (erro) {
      emit(PersonagemErro('Erro ao excluir personagem: $erro'));
    }
  }
}
