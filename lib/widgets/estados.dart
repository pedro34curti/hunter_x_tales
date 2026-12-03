import 'package:material_ui/material_ui.dart';

import '../constants.dart';

// Widgets simples usados por todas as listas para mostrar cada estado do Cubit.

class CarregandoWidget extends StatelessWidget {
  const CarregandoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

// Estado "vazio": mensagem + botão para criar o primeiro registro.
class VazioWidget extends StatelessWidget {
  final String mensagem;
  final String textoBotao;
  final VoidCallback aoTocar;

  const VazioWidget({super.key, required this.mensagem, required this.textoBotao, required this.aoTocar});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 48),
            const SizedBox(height: 12),
            Text(mensagem, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton.icon(onPressed: aoTocar, icon: const Icon(Icons.add), label: Text(textoBotao)),
          ],
        ),
      ),
    );
  }
}

// Estado "erro": mensagem clara + botão "Tentar de novo".
class ErroWidget extends StatelessWidget {
  final String mensagem;
  final VoidCallback aoTentarDeNovo;

  const ErroWidget({super.key, required this.mensagem, required this.aoTentarDeNovo});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
            const SizedBox(height: 12),
            Text(mensagem, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: aoTentarDeNovo, child: const Text('Tentar de novo')),
          ],
        ),
      ),
    );
  }
}

// Ícone discreto que aparece nos registros ainda não enviados ao Supabase.
class IconePendente extends StatelessWidget {
  final String syncStatus;

  const IconePendente({super.key, required this.syncStatus});

  @override
  Widget build(BuildContext context) {
    if (syncStatus == statusPendente) {
      return const Tooltip(
        message: 'Pendente de sincronização',
        child: Icon(Icons.cloud_upload_outlined, size: 18, color: Colors.amber),
      );
    }
    return const SizedBox.shrink();
  }
}

// Caixa de confirmação usada antes de excluir algo. Devolve true se confirmou.
Future<bool> confirmar(BuildContext context, String titulo, String mensagem) async {
  final resposta = await showDialog<bool>(
    context: context,
    builder: (contextoDialogo) {
      return AlertDialog(
        title: Text(titulo),
        content: Text(mensagem),
        actions: [
          TextButton(onPressed: () => Navigator.pop(contextoDialogo, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(contextoDialogo, true), child: const Text('Confirmar')),
        ],
      );
    },
  );
  return resposta == true;
}
