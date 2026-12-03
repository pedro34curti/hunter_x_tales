import 'package:material_ui/material_ui.dart';

import '../cubits/item_cubit.dart';
import '../database/database.dart';
import '../widgets/estados.dart';
import '../widgets/foto_widget.dart';

// Formulário de item do inventário (com foto opcional pela câmera ou galeria).
class ItemFormScreen extends StatefulWidget {
  final ItemCubit cubit;
  final Item? item; // null = novo item

  const ItemFormScreen({super.key, required this.cubit, this.item});

  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final formulario = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final quantidadeController = TextEditingController(text: '1');
  final descricaoController = TextEditingController();
  String? fotoPath;

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      nomeController.text = widget.item!.nome;
      quantidadeController.text = widget.item!.quantidade.toString();
      descricaoController.text = widget.item!.descricao;
      fotoPath = widget.item!.fotoPath;
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    quantidadeController.dispose();
    descricaoController.dispose();
    super.dispose();
  }

  String? validarNome(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Informe o nome do item';
    }
    return null;
  }

  String? validarQuantidade(String? valor) {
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
      widget.item,
      nomeController.text,
      int.parse(quantidadeController.text),
      descricaoController.text,
      fotoPath,
    );
    if (mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> excluir() async {
    final ok = await confirmar(context, 'Excluir item', 'Excluir "${widget.item!.nome}" do inventário?');
    if (!ok) {
      return;
    }
    await widget.cubit.excluir(widget.item!.id);
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item == null ? 'Novo item' : 'Editar item'),
        actions: [
          if (widget.item != null)
            IconButton(onPressed: excluir, icon: const Icon(Icons.delete_outline), tooltip: 'Excluir'),
        ],
      ),
      body: Form(
        key: formulario,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: FotoWidget(
                caminho: fotoPath,
                tamanho: 120,
                iconeVazio: Icons.backpack_outlined,
                aoAlterar: (novoCaminho) => setState(() => fotoPath = novoCaminho),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome'),
              validator: validarNome,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: quantidadeController,
              decoration: const InputDecoration(labelText: 'Quantidade'),
              keyboardType: TextInputType.number,
              validator: validarQuantidade,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: descricaoController,
              decoration: const InputDecoration(labelText: 'Descrição'),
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
