import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/campanha_cubit.dart';
import '../widgets/estados.dart';
import 'campanha_detalhe_screen.dart';
import 'campanha_form_screen.dart';

// Lista de campanhas (mesas) com a contagem de personagens.
class CampanhasScreen extends StatelessWidget {
  const CampanhasScreen({super.key});

  void abrirFormulario(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const CampanhaFormScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campanhas')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(context),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<CampanhaCubit, CampanhaState>(
        builder: (context, state) {
          if (state is CampanhaCarregando || state is CampanhaInicial) {
            return const CarregandoWidget();
          }
          if (state is CampanhaErro) {
            return ErroWidget(mensagem: state.mensagem, aoTentarDeNovo: () => context.read<CampanhaCubit>().carregar());
          }

          final campanhas = (state as CampanhaCarregada).campanhas;
          if (campanhas.isEmpty) {
            return VazioWidget(
              mensagem: 'Nenhuma campanha cadastrada.',
              textoBotao: 'Criar a primeira campanha',
              aoTocar: () => abrirFormulario(context),
            );
          }

          return ListView.builder(
            itemCount: campanhas.length,
            itemBuilder: (context, indice) {
              final item = campanhas[indice];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: ListTile(
                  leading: const Icon(Icons.flag),
                  title: Text(item.campanha.nome),
                  subtitle: Text('Mestre: ${item.campanha.mestre}\n${item.totalPersonagens} personagem(ns)'),
                  isThreeLine: true,
                  trailing: IconePendente(syncStatus: item.campanha.syncStatus),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CampanhaDetalheScreen(campanhaId: item.campanha.id)),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
