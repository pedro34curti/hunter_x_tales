import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/campanha_cubit.dart';
import '../database/database.dart';

// Formulário usado para criar (campanha == null) ou editar uma campanha.
class CampanhaFormScreen extends StatefulWidget {
  final Campanha? campanha;

  const CampanhaFormScreen({super.key, this.campanha});

  @override
  State<CampanhaFormScreen> createState() => _CampanhaFormScreenState();
}

class _CampanhaFormScreenState extends State<CampanhaFormScreen> {
  final formulario = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final mestreController = TextEditingController();
  final descricaoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Na edição, preenche os campos com os dados atuais.
    if (widget.campanha != null) {
      nomeController.text = widget.campanha!.nome;
      mestreController.text = widget.campanha!.mestre;
      descricaoController.text = widget.campanha!.descricao;
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    mestreController.dispose();
    descricaoController.dispose();
    super.dispose();
  }

  String? obrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  Future<void> salvar() async {
    if (!formulario.currentState!.validate()) {
      return;
    }
    await context.read<CampanhaCubit>().salvar(
      widget.campanha?.id,
      nomeController.text,
      mestreController.text,
      descricaoController.text,
    );
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    String titulo = 'Nova campanha';
    if (widget.campanha != null) {
      titulo = 'Editar campanha';
    }

    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Form(
        key: formulario,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome da campanha'),
              validator: obrigatorio,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: mestreController,
              decoration: const InputDecoration(labelText: 'Mestre'),
              validator: obrigatorio,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: descricaoController,
              decoration: const InputDecoration(labelText: 'Descrição'),
              maxLines: 4,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(onPressed: salvar, icon: const Icon(Icons.save), label: const Text('Salvar')),
          ],
        ),
      ),
    );
  }
}
