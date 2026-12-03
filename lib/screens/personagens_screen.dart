import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../cubits/campanha_cubit.dart';
import '../cubits/personagem_cubit.dart';
import '../widgets/estados.dart';
import '../widgets/foto_widget.dart';
import 'ficha_screen.dart';
import 'personagem_form_screen.dart';

// Lista de personagens com busca por nome e filtros por campanha e tipo de Nen.
class PersonagensScreen extends StatefulWidget {
  const PersonagensScreen({super.key});

  @override
  State<PersonagensScreen> createState() => _PersonagensScreenState();
}

class _PersonagensScreenState extends State<PersonagensScreen> {
  final buscaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    buscaController.text = context.read<PersonagemCubit>().busca;
  }

  @override
  void dispose() {
    buscaController.dispose();
    super.dispose();
  }

  void abrirFormulario() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const PersonagemFormScreen()));
  }

  // Lista de opções do filtro de campanha (vem do CampanhaCubit).
  List<DropdownMenuItem<String?>> opcoesCampanha() {
    final opcoes = <DropdownMenuItem<String?>>[const DropdownMenuItem(value: null, child: Text('Todas as campanhas'))];
    final state = context.read<CampanhaCubit>().state;
    if (state is CampanhaCarregada) {
      for (final item in state.campanhas) {
        opcoes.add(DropdownMenuItem(value: item.campanha.id, child: Text(item.campanha.nome)));
      }
    }
    return opcoes;
  }

  List<DropdownMenuItem<String?>> opcoesTipoNen() {
    final opcoes = <DropdownMenuItem<String?>>[
      const DropdownMenuItem(value: null, child: Text('Todos os tipos de Nen')),
    ];
    for (final tipo in tiposNen) {
      opcoes.add(DropdownMenuItem(value: tipo, child: Text(tipo)));
    }
    return opcoes;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PersonagemCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Personagens')),
      floatingActionButton: FloatingActionButton(onPressed: abrirFormulario, child: const Icon(Icons.add)),
      body: Column(
        children: [
          // ===== BUSCA E FILTROS =====
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Column(
              children: [
                TextField(
                  controller: buscaController,
                  decoration: const InputDecoration(labelText: 'Pesquisar por nome', prefixIcon: Icon(Icons.search)),
                  onChanged: cubit.pesquisar,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String?>(
                        initialValue: cubit.filtroCampanhaId,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Campanha'),
                        items: opcoesCampanha(),
                        onChanged: cubit.filtrarPorCampanha,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String?>(
                        initialValue: cubit.filtroTipoNen,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'Tipo de Nen'),
                        items: opcoesTipoNen(),
                        onChanged: cubit.filtrarPorTipoNen,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ===== LISTA (redesenhada conforme o estado do Cubit) =====
          Expanded(
            child: BlocBuilder<PersonagemCubit, PersonagemState>(
              builder: (context, state) {
                if (state is PersonagemCarregando || state is PersonagemInicial) {
                  return const CarregandoWidget();
                }
                if (state is PersonagemErro) {
                  return ErroWidget(mensagem: state.mensagem, aoTentarDeNovo: cubit.carregar);
                }

                final personagens = (state as PersonagemCarregado).personagens;
                if (personagens.isEmpty) {
                  return VazioWidget(
                    mensagem: 'Nenhum personagem encontrado.',
                    textoBotao: 'Criar personagem',
                    aoTocar: abrirFormulario,
                  );
                }

                return ListView.builder(
                  itemCount: personagens.length,
                  itemBuilder: (context, indice) {
                    final personagem = personagens[indice];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      child: ListTile(
                        leading: FotoWidget(caminho: personagem.fotoPath, tamanho: 48),
                        title: Text(personagem.nome),
                        subtitle: Text('${personagem.tipoNen} • ${personagem.conceito}'),
                        trailing: IconePendente(syncStatus: personagem.syncStatus),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => FichaScreen(personagemId: personagem.id)),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
