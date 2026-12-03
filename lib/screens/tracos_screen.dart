import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/traco_cubit.dart';
import '../database/database.dart';
import '../widgets/estados.dart';
import 'traco_form_screen.dart';

// Catálogo de traços (CRUD).
class TracosScreen extends StatelessWidget {
  const TracosScreen({super.key});

  void abrirFormulario(BuildContext context, Traco? traco) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => TracoFormScreen(traco: traco)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de Traços')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(context, null),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<TracoCubit, TracoState>(
        builder: (context, state) {
          final cubit = context.read<TracoCubit>();
          if (state is TracoCarregando || state is TracoInicial) {
            return const CarregandoWidget();
          }
          if (state is TracoErro) {
            return ErroWidget(mensagem: state.mensagem, aoTentarDeNovo: cubit.carregar);
          }

          final tracos = (state as TracoCarregado).tracos;
          if (tracos.isEmpty) {
            return VazioWidget(
              mensagem: 'O catálogo de traços está vazio.',
              textoBotao: 'Cadastrar traço',
              aoTocar: () => abrirFormulario(context, null),
            );
          }

          return ListView.builder(
            itemCount: tracos.length,
            itemBuilder: (context, indice) {
              final traco = tracos[indice];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: ListTile(
                  title: Text(traco.nome),
                  subtitle: Text('Efeito: ${traco.efeito}\n${traco.descricao}'),
                  isThreeLine: true,
                  onTap: () => abrirFormulario(context, traco),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconePendente(syncStatus: traco.syncStatus),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Excluir',
                        onPressed: () async {
                          final ok = await confirmar(
                            context,
                            'Excluir traço',
                            'Excluir "${traco.nome}" do catálogo? Ele também sai dos personagens que o têm.',
                          );
                          if (ok) {
                            cubit.excluir(traco.id);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
