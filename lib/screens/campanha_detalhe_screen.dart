import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/campanha_cubit.dart';
import '../cubits/personagem_cubit.dart';
import '../database/database.dart';
import '../repositories/personagem_repository.dart';
import '../widgets/estados.dart';
import '../widgets/foto_widget.dart';
import 'campanha_form_screen.dart';
import 'ficha_screen.dart';

// Detalhes de uma campanha e os personagens vinculados a ela.
class CampanhaDetalheScreen extends StatelessWidget {
  final String campanhaId;

  const CampanhaDetalheScreen({super.key, required this.campanhaId});

  // Procura a campanha na lista já carregada pelo CampanhaCubit.
  Campanha? buscarCampanha(CampanhaState state) {
    if (state is CampanhaCarregada) {
      for (final item in state.campanhas) {
        if (item.campanha.id == campanhaId) {
          return item.campanha;
        }
      }
    }
    return null;
  }

  Future<void> excluir(BuildContext context, Campanha campanha) async {
    final ok = await confirmar(
      context,
      'Excluir campanha',
      'Excluir "${campanha.nome}"? Os personagens continuam existindo, apenas sem campanha.',
    );
    if (!ok || !context.mounted) {
      return;
    }
    await context.read<CampanhaCubit>().excluir(campanha.id);
    if (context.mounted) {
      // Os personagens mudaram (ficaram sem campanha): recarrega a lista deles.
      context.read<PersonagemCubit>().carregar();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Um PersonagemCubit só desta tela, já filtrado pela campanha.
    return BlocProvider(
      create: (_) => PersonagemCubit(context.read<PersonagemRepository>(), campanhaId: campanhaId)..carregar(),
      child: BlocBuilder<CampanhaCubit, CampanhaState>(
        builder: (context, state) {
          final campanha = buscarCampanha(state);
          if (campanha == null) {
            return Scaffold(appBar: AppBar(), body: const CarregandoWidget());
          }

          return Scaffold(
            appBar: AppBar(
              title: Text(campanha.nome),
              actions: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  tooltip: 'Editar',
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => CampanhaFormScreen(campanha: campanha)));
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Excluir',
                  onPressed: () => excluir(context, campanha),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Mestre: ${campanha.mestre}', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(campanha.descricao.isEmpty ? 'Sem descrição.' : campanha.descricao),
                const Divider(height: 32),
                Text('Personagens da campanha', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                const ListaPersonagensDaCampanha(),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ListaPersonagensDaCampanha extends StatelessWidget {
  const ListaPersonagensDaCampanha({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonagemCubit, PersonagemState>(
      builder: (context, state) {
        if (state is PersonagemErro) {
          return Text(state.mensagem);
        }
        if (state is! PersonagemCarregado) {
          return const CarregandoWidget();
        }
        if (state.personagens.isEmpty) {
          return const Text('Nenhum personagem nesta campanha. Ao criar um personagem, escolha esta campanha.');
        }

        final cubitDaTela = context.read<PersonagemCubit>();
        final linhas = <Widget>[];
        for (final personagem in state.personagens) {
          linhas.add(
            Card(
              child: ListTile(
                leading: FotoWidget(caminho: personagem.fotoPath, tamanho: 40),
                title: Text(personagem.nome),
                subtitle: Text(personagem.tipoNen),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => FichaScreen(personagemId: personagem.id)),
                  );
                  // Ao voltar da ficha, atualiza a lista desta tela.
                  cubitDaTela.carregar();
                },
              ),
            ),
          );
        }
        return Column(children: linhas);
      },
    );
  }
}
