import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../cubits/campanha_cubit.dart';
import '../cubits/personagem_cubit.dart';
import '../database/database.dart';
import '../widgets/foto_widget.dart';

// Formulário em etapas (Stepper) para criar ou editar um personagem:
// 1) Conceito  2) Atributos  3) Tipo de Nen  4) Foto
class PersonagemFormScreen extends StatefulWidget {
  final Personagem? personagem; // null = novo personagem

  const PersonagemFormScreen({super.key, this.personagem});

  @override
  State<PersonagemFormScreen> createState() => _PersonagemFormScreenState();
}

class _PersonagemFormScreenState extends State<PersonagemFormScreen> {
  int etapaAtual = 0;

  final nomeController = TextEditingController();
  final conceitoController = TextEditingController();
  final atributo1Controller = TextEditingController(text: '0');
  final atributo2Controller = TextEditingController(text: '0');
  final atributo3Controller = TextEditingController(text: '0');
  final atributo4Controller = TextEditingController(text: '0');
  final pontosController = TextEditingController(text: '0');

  String? campanhaId;
  String tipoNen = tiposNen[0];
  String? fotoPath;
  String? mensagemErro;

  @override
  void initState() {
    super.initState();
    final p = widget.personagem;
    if (p != null) {
      nomeController.text = p.nome;
      conceitoController.text = p.conceito;
      atributo1Controller.text = p.atributo1.toString();
      atributo2Controller.text = p.atributo2.toString();
      atributo3Controller.text = p.atributo3.toString();
      atributo4Controller.text = p.atributo4.toString();
      pontosController.text = p.pontosDesenvolvimento.toString();
      campanhaId = p.campanhaId;
      tipoNen = p.tipoNen;
      fotoPath = p.fotoPath;
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    conceitoController.dispose();
    atributo1Controller.dispose();
    atributo2Controller.dispose();
    atributo3Controller.dispose();
    atributo4Controller.dispose();
    pontosController.dispose();
    super.dispose();
  }

  // Converte o texto em número. Texto inválido vira -1 (e a validação reclama).
  int lerNumero(TextEditingController controller) {
    final numero = int.tryParse(controller.text.trim());
    if (numero == null) {
      return -1;
    }
    return numero;
  }

  Future<void> salvar() async {
    final cubit = context.read<PersonagemCubit>();

    if (nomeController.text.trim().isEmpty) {
      setState(() {
        mensagemErro = 'Informe o nome do personagem.';
        etapaAtual = 0;
      });
      return;
    }

    final atributos = [
      lerNumero(atributo1Controller),
      lerNumero(atributo2Controller),
      lerNumero(atributo3Controller),
      lerNumero(atributo4Controller),
    ];
    final pontos = lerNumero(pontosController);

    // A regra de validação fica no Cubit.
    final erro = cubit.validarPontos(atributos, pontos);
    if (erro != null) {
      setState(() {
        mensagemErro = erro;
        etapaAtual = 1;
      });
      return;
    }

    await cubit.salvar(
      antigo: widget.personagem,
      nome: nomeController.text,
      conceito: conceitoController.text,
      tipoNen: tipoNen,
      campanhaId: campanhaId,
      atributos: atributos,
      pontosDesenvolvimento: pontos,
      fotoPath: fotoPath,
    );
    if (mounted) {
      Navigator.pop(context);
    }
  }

  List<DropdownMenuItem<String?>> opcoesCampanha() {
    final opcoes = <DropdownMenuItem<String?>>[const DropdownMenuItem(value: null, child: Text('Sem campanha'))];
    final state = context.read<CampanhaCubit>().state;
    if (state is CampanhaCarregada) {
      for (final item in state.campanhas) {
        opcoes.add(DropdownMenuItem(value: item.campanha.id, child: Text(item.campanha.nome)));
      }
    }
    return opcoes;
  }

  Widget campoNumero(String rotulo, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: rotulo),
        keyboardType: TextInputType.number,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Se a campanha escolhida foi excluída, volta para "sem campanha".
    final opcoes = opcoesCampanha();
    bool campanhaExiste = false;
    for (final opcao in opcoes) {
      if (opcao.value == campanhaId) {
        campanhaExiste = true;
      }
    }
    if (!campanhaExiste) {
      campanhaId = null;
    }

    final etapas = [
      Step(
        title: const Text('Conceito'),
        isActive: etapaAtual >= 0,
        content: Column(
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(labelText: 'Nome'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: conceitoController,
              decoration: const InputDecoration(labelText: 'Conceito (ex.: caçador de tesouros)'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: campanhaId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Campanha'),
              items: opcoes,
              onChanged: (valor) => setState(() => campanhaId = valor),
            ),
          ],
        ),
      ),
      Step(
        title: const Text('Atributos'),
        isActive: etapaAtual >= 1,
        content: Column(
          children: [
            campoNumero(nomesAtributos[0], atributo1Controller),
            campoNumero(nomesAtributos[1], atributo2Controller),
            campoNumero(nomesAtributos[2], atributo3Controller),
            campoNumero(nomesAtributos[3], atributo4Controller),
            campoNumero('Pontos de Desenvolvimento', pontosController),
          ],
        ),
      ),
      Step(
        title: const Text('Tipo de Nen'),
        isActive: etapaAtual >= 2,
        content: RadioGroup<String>(
          groupValue: tipoNen,
          onChanged: (valor) => setState(() => tipoNen = valor ?? tipoNen),
          child: Column(
            children: [for (final tipo in tiposNen) RadioListTile<String>(title: Text(tipo), value: tipo)],
          ),
        ),
      ),
      Step(
        title: const Text('Foto'),
        isActive: etapaAtual >= 3,
        content: FotoWidget(
          caminho: fotoPath,
          tamanho: 140,
          aoAlterar: (novoCaminho) => setState(() => fotoPath = novoCaminho),
        ),
      ),
    ];

    String titulo = 'Novo personagem';
    if (widget.personagem != null) {
      titulo = 'Editar personagem';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        actions: [IconButton(onPressed: salvar, icon: const Icon(Icons.save), tooltip: 'Salvar')],
      ),
      body: Column(
        children: [
          if (mensagemErro != null)
            Container(
              width: double.infinity,
              color: Colors.red.shade900,
              padding: const EdgeInsets.all(12),
              child: Text(mensagemErro!),
            ),
          Expanded(
            child: Stepper(
              currentStep: etapaAtual,
              steps: etapas,
              onStepTapped: (indice) => setState(() => etapaAtual = indice),
              onStepContinue: () {
                if (etapaAtual < etapas.length - 1) {
                  setState(() => etapaAtual = etapaAtual + 1);
                } else {
                  salvar();
                }
              },
              onStepCancel: () {
                if (etapaAtual > 0) {
                  setState(() => etapaAtual = etapaAtual - 1);
                }
              },
              controlsBuilder: (context, detalhes) {
                String textoContinuar = 'Próximo';
                if (etapaAtual == etapas.length - 1) {
                  textoContinuar = 'Salvar';
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      FilledButton(onPressed: detalhes.onStepContinue, child: Text(textoContinuar)),
                      const SizedBox(width: 8),
                      if (etapaAtual > 0) TextButton(onPressed: detalhes.onStepCancel, child: const Text('Voltar')),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
