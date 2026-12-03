import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/traco_cubit.dart';
import '../database/database.dart';

class TracoFormScreen extends StatefulWidget {
  final Traco? traco; // null = novo traço

  const TracoFormScreen({super.key, this.traco});

  @override
  State<TracoFormScreen> createState() => _TracoFormScreenState();
}

class _TracoFormScreenState extends State<TracoFormScreen> {
  final formulario = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final descricaoController = TextEditingController();
  final efeitoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.traco != null) {
      nomeController.text = widget.traco!.nome;
      descricaoController.text = widget.traco!.descricao;
      efeitoController.text = widget.traco!.efeito;
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    descricaoController.dispose();
    efeitoController.dispose();
    super.dispose();
  }

  String? validarNome(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Informe o nome do traço';
    }
    return null;
  }

  Future<void> salvar() async {
    if (!formulario.currentState!.validate()) {
      return;
    }
    await context.read<TracoCubit>().salvar(
      widget.traco?.id,
      nomeController.text,
      descricaoController.text,
      efeitoController.text,
    );
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.traco == null ? 'Novo traço' : 'Editar traço')),
      body: Form(
        key: formulario,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome'),
              validator: validarNome,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: descricaoController,
              decoration: const InputDecoration(labelText: 'Descrição'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: efeitoController,
              decoration: const InputDecoration(labelText: 'Efeito'),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(onPressed: salvar, icon: const Icon(Icons.save), label: const Text('Salvar')),
          ],
        ),
      ),
    );
  }
}
