import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../cubits/tecnica_cubit.dart';
import '../database/database.dart';

// Formulário de técnica de Nen (Hatsu). Recebe o Cubit da ficha.
class TecnicaFormScreen extends StatefulWidget {
  final TecnicaCubit cubit;
  final TecnicaNen? tecnica; // null = nova técnica

  const TecnicaFormScreen({super.key, required this.cubit, this.tecnica});

  @override
  State<TecnicaFormScreen> createState() => _TecnicaFormScreenState();
}

class _TecnicaFormScreenState extends State<TecnicaFormScreen> {
  final formulario = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final descricaoController = TextEditingController();
  final custoController = TextEditingController(text: '0');
  int grau = 1;

  @override
  void initState() {
    super.initState();
    if (widget.tecnica != null) {
      nomeController.text = widget.tecnica!.nome;
      descricaoController.text = widget.tecnica!.descricao;
      custoController.text = widget.tecnica!.custo.toString();
      grau = widget.tecnica!.grau;
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    descricaoController.dispose();
    custoController.dispose();
    super.dispose();
  }

  String? validarNome(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Informe o nome da técnica';
    }
    return null;
  }

  String? validarCusto(String? valor) {
    final numero = int.tryParse(valor ?? '');
    if (numero == null || numero < 0) {
      return 'Informe um número inteiro igual ou maior que zero';
    }
    return null;
  }

  Future<void> salvar() async {
    if (!formulario.currentState!.validate()) {
      return;
    }
    await widget.cubit.salvar(
      widget.tecnica?.id,
      nomeController.text,
      descricaoController.text,
      grau,
      int.parse(custoController.text),
    );
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final opcoesGrau = <DropdownMenuItem<int>>[];
    for (int valor = 1; valor <= 5; valor++) {
      opcoesGrau.add(DropdownMenuItem(value: valor, child: Text('$valor - ${nomeDoGrau(valor)}')));
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.tecnica == null ? 'Nova técnica' : 'Editar técnica')),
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
              maxLines: 4,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              initialValue: grau,
              decoration: const InputDecoration(labelText: 'Grau de proficiência'),
              items: opcoesGrau,
              onChanged: (valor) => setState(() => grau = valor ?? 1),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: custoController,
              decoration: const InputDecoration(labelText: 'Custo'),
              keyboardType: TextInputType.number,
              validator: validarCusto,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(onPressed: salvar, icon: const Icon(Icons.save), label: const Text('Salvar')),
          ],
        ),
      ),
    );
  }
}
