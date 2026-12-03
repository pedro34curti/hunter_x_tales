import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../cubits/campanha_cubit.dart';
import '../cubits/item_cubit.dart';
import '../cubits/personagem_cubit.dart';
import '../cubits/tecnica_cubit.dart';
import '../cubits/traco_cubit.dart';
import '../database/database.dart';
import '../repositories/item_repository.dart';
import '../repositories/tecnica_repository.dart';
import '../repositories/traco_repository.dart';
import '../widgets/estados.dart';
import '../widgets/foto_widget.dart';
import 'item_form_screen.dart';
import 'personagem_form_screen.dart';
import 'tecnica_form_screen.dart';

// Ficha completa do personagem, organizada em 4 abas:
// Geral | Técnicas | Traços | Inventário
class FichaScreen extends StatefulWidget {
  final String personagemId;

  const FichaScreen({super.key, required this.personagemId});

  @override
  State<FichaScreen> createState() => _FichaScreenState();
}

class _FichaScreenState extends State<FichaScreen> {
  Personagem? personagem;
  bool carregando = true;

  @override
  void initState() {
    super.initState();
    carregarPersonagem();
  }

  Future<void> carregarPersonagem() async {
    final encontrado = await context.read<PersonagemCubit>().buscarPorId(widget.personagemId);
    setState(() {
      personagem = encontrado;
      carregando = false;
    });
  }

  Future<void> editar() async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => PersonagemFormScreen(personagem: personagem)));
    // Ao voltar do formulário, recarrega a ficha com os dados novos.
    await carregarPersonagem();
    if (mounted) {
      context.read<CampanhaCubit>().carregar(); // a contagem por campanha pode ter mudado
    }
  }

  Future<void> excluir() async {
    final ok = await confirmar(
      context,
      'Excluir personagem',
      'Excluir "${personagem!.nome}"? As técnicas e os itens dele também serão excluídos.',
    );
    if (!ok || !mounted) {
      return;
    }
    await context.read<PersonagemCubit>().excluir(personagem!.id);
    if (mounted) {
      context.read<CampanhaCubit>().carregar();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (carregando) {
      return Scaffold(appBar: AppBar(), body: const CarregandoWidget());
    }
    if (personagem == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Personagem não encontrado.')),
      );
    }

    final id = personagem!.id;

    // Cada aba tem o seu Cubit, ligado a este personagem.
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => TecnicaCubit(context.read<TecnicaRepository>(), id)..carregar()),
        BlocProvider(create: (_) => TracosDoPersonagemCubit(context.read<TracoRepository>(), id)..carregar()),
        BlocProvider(create: (_) => ItemCubit(context.read<ItemRepository>(), id)..carregar()),
      ],
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: Text(personagem!.nome),
            actions: [
              IconButton(onPressed: editar, icon: const Icon(Icons.edit), tooltip: 'Editar ficha'),
              IconButton(onPressed: excluir, icon: const Icon(Icons.delete_outline), tooltip: 'Excluir'),
            ],
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Geral'),
                Tab(text: 'Técnicas'),
                Tab(text: 'Traços'),
                Tab(text: 'Inventário'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              AbaGeral(personagem: personagem!),
              const AbaTecnicas(),
              const AbaTracos(),
              const AbaInventario(),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================== ABA GERAL =====================
class AbaGeral extends StatelessWidget {
  final Personagem personagem;

  const AbaGeral({super.key, required this.personagem});

  String nomeDaCampanha(BuildContext context) {
    if (personagem.campanhaId == null) {
      return 'Sem campanha';
    }
    final state = context.read<CampanhaCubit>().state;
    if (state is CampanhaCarregada) {
      for (final item in state.campanhas) {
        if (item.campanha.id == personagem.campanhaId) {
          return item.campanha.nome;
        }
      }
    }
    return 'Sem campanha';
  }

  Widget linha(String rotulo, String valor) {
    return ListTile(
      dense: true,
      title: Text(rotulo),
      trailing: Text(valor, style: const TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titulo = Theme.of(context).textTheme.titleMedium;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(child: FotoWidget(caminho: personagem.fotoPath, tamanho: 160)),
        const SizedBox(height: 16),
        Text('Informações gerais', style: titulo),
        linha('Conceito', personagem.conceito.isEmpty ? '-' : personagem.conceito),
        linha('Campanha', nomeDaCampanha(context)),
        linha('Tipo de Nen', personagem.tipoNen),
        const Divider(),
        Text('Atributos', style: titulo),
        linha(nomesAtributos[0], personagem.atributo1.toString()),
        linha(nomesAtributos[1], personagem.atributo2.toString()),
        linha(nomesAtributos[2], personagem.atributo3.toString()),
        linha(nomesAtributos[3], personagem.atributo4.toString()),
        const Divider(),
        linha('Pontos de Desenvolvimento', personagem.pontosDesenvolvimento.toString()),
        if (personagem.syncStatus == statusPendente)
          const ListTile(
            leading: Icon(Icons.cloud_upload_outlined, color: Colors.amber),
            title: Text('Alterações pendentes de sincronização'),
          ),
      ],
    );
  }
}

// ===================== ABA TÉCNICAS =====================
class AbaTecnicas extends StatelessWidget {
  const AbaTecnicas({super.key});

  void abrirFormulario(BuildContext context, TecnicaNen? tecnica) {
    final cubit = context.read<TecnicaCubit>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TecnicaFormScreen(cubit: cubit, tecnica: tecnica),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TecnicaCubit, TecnicaState>(
      builder: (context, state) {
        final cubit = context.read<TecnicaCubit>();
        if (state is TecnicaErro) {
          return ErroWidget(mensagem: state.mensagem, aoTentarDeNovo: cubit.carregar);
        }
        if (state is! TecnicaCarregada) {
          return const CarregandoWidget();
        }
        if (state.tecnicas.isEmpty) {
          return VazioWidget(
            mensagem: 'Este personagem ainda não tem técnicas de Nen.',
            textoBotao: 'Nova técnica',
            aoTocar: () => abrirFormulario(context, null),
          );
        }

        final cartoes = <Widget>[
          FilledButton.icon(
            onPressed: () => abrirFormulario(context, null),
            icon: const Icon(Icons.add),
            label: const Text('Nova técnica'),
          ),
        ];
        for (final tecnica in state.tecnicas) {
          cartoes.add(
            Card(
              child: ListTile(
                title: Text(tecnica.nome),
                subtitle: Text(
                  'Grau ${tecnica.grau} - ${nomeDoGrau(tecnica.grau)} • Custo ${tecnica.custo}\n${tecnica.descricao}',
                ),
                isThreeLine: true,
                onTap: () => abrirFormulario(context, tecnica),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconePendente(syncStatus: tecnica.syncStatus),
                    IconButton(
                      tooltip: 'Evoluir grau',
                      icon: const Icon(Icons.trending_up),
                      onPressed: tecnica.grau >= 5 ? null : () => cubit.evoluirGrau(tecnica),
                    ),
                    IconButton(
                      tooltip: 'Excluir',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final ok = await confirmar(context, 'Excluir técnica', 'Excluir "${tecnica.nome}"?');
                        if (ok) {
                          cubit.excluir(tecnica.id);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return ListView(padding: const EdgeInsets.all(12), children: cartoes);
      },
    );
  }
}

// ===================== ABA TRAÇOS =====================
class AbaTracos extends StatelessWidget {
  const AbaTracos({super.key});

  // Abre uma lista com o catálogo para escolher o traço que será ligado ao personagem.
  Future<void> escolherTraco(BuildContext context, List<Traco> jaAssociados) async {
    final cubit = context.read<TracosDoPersonagemCubit>();
    final catalogoState = context.read<TracoCubit>().state;

    final disponiveis = <Traco>[];
    if (catalogoState is TracoCarregado) {
      for (final traco in catalogoState.tracos) {
        bool jaTem = false;
        for (final associado in jaAssociados) {
          if (associado.id == traco.id) {
            jaTem = true;
          }
        }
        if (!jaTem) {
          disponiveis.add(traco);
        }
      }
    }

    final escolhido = await showDialog<Traco>(
      context: context,
      builder: (contextoDialogo) {
        Widget conteudo;
        if (disponiveis.isEmpty) {
          conteudo = const Text('Não há traços disponíveis. Cadastre traços no Catálogo de Traços.');
        } else {
          final opcoes = <Widget>[];
          for (final traco in disponiveis) {
            opcoes.add(
              ListTile(
                title: Text(traco.nome),
                subtitle: Text(traco.efeito),
                onTap: () => Navigator.pop(contextoDialogo, traco),
              ),
            );
          }
          conteudo = SizedBox(
            width: double.maxFinite,
            child: ListView(shrinkWrap: true, children: opcoes),
          );
        }
        return AlertDialog(
          title: const Text('Adicionar traço'),
          content: conteudo,
          actions: [TextButton(onPressed: () => Navigator.pop(contextoDialogo), child: const Text('Fechar'))],
        );
      },
    );

    if (escolhido != null) {
      cubit.associar(escolhido.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TracosDoPersonagemCubit, TracoState>(
      builder: (context, state) {
        final cubit = context.read<TracosDoPersonagemCubit>();
        if (state is TracoErro) {
          return ErroWidget(mensagem: state.mensagem, aoTentarDeNovo: cubit.carregar);
        }
        if (state is! TracoCarregado) {
          return const CarregandoWidget();
        }
        if (state.tracos.isEmpty) {
          return VazioWidget(
            mensagem: 'Este personagem ainda não tem traços.',
            textoBotao: 'Adicionar traço',
            aoTocar: () => escolherTraco(context, state.tracos),
          );
        }

        final cartoes = <Widget>[
          FilledButton.icon(
            onPressed: () => escolherTraco(context, state.tracos),
            icon: const Icon(Icons.add),
            label: const Text('Adicionar traço'),
          ),
        ];
        for (final traco in state.tracos) {
          cartoes.add(
            Card(
              child: ListTile(
                title: Text(traco.nome),
                subtitle: Text('Efeito: ${traco.efeito}\n${traco.descricao}'),
                isThreeLine: true,
                trailing: IconButton(
                  tooltip: 'Remover do personagem',
                  icon: const Icon(Icons.link_off),
                  onPressed: () => cubit.desassociar(traco.id),
                ),
              ),
            ),
          );
        }
        return ListView(padding: const EdgeInsets.all(12), children: cartoes);
      },
    );
  }
}

// ===================== ABA INVENTÁRIO =====================
class AbaInventario extends StatelessWidget {
  const AbaInventario({super.key});

  void abrirFormulario(BuildContext context, Item? item) {
    final cubit = context.read<ItemCubit>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ItemFormScreen(cubit: cubit, item: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItemCubit, ItemState>(
      builder: (context, state) {
        final cubit = context.read<ItemCubit>();
        if (state is ItemErro) {
          return ErroWidget(mensagem: state.mensagem, aoTentarDeNovo: cubit.carregar);
        }
        if (state is! ItemCarregado) {
          return const CarregandoWidget();
        }
        if (state.itens.isEmpty) {
          return VazioWidget(
            mensagem: 'O inventário está vazio.',
            textoBotao: 'Adicionar item',
            aoTocar: () => abrirFormulario(context, null),
          );
        }

        final cartoes = <Widget>[
          FilledButton.icon(
            onPressed: () => abrirFormulario(context, null),
            icon: const Icon(Icons.add),
            label: const Text('Adicionar item'),
          ),
        ];
        for (final item in state.itens) {
          cartoes.add(
            Card(
              child: ListTile(
                leading: FotoWidget(caminho: item.fotoPath, tamanho: 48, iconeVazio: Icons.backpack_outlined),
                title: Text(item.nome),
                subtitle: Text(item.descricao),
                onTap: () => abrirFormulario(context, item),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconePendente(syncStatus: item.syncStatus),
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () => cubit.diminuirQuantidade(item),
                    ),
                    Text('${item.quantidade}', style: const TextStyle(fontSize: 16)),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () => cubit.aumentarQuantidade(item),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return ListView(padding: const EdgeInsets.all(12), children: cartoes);
      },
    );
  }
}
