import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../services/foto_service.dart';

// Mostra uma foto (ou um ícone, se não houver) e, ao tocar,
// permite tirar foto pela câmera, escolher da galeria ou remover.
// Quando a foto muda, avisa a tela pelo "aoAlterar" com o novo caminho (ou null).
class FotoWidget extends StatelessWidget {
  final String? caminho;
  final double tamanho;
  final IconData iconeVazio;
  final void Function(String? novoCaminho)? aoAlterar;

  const FotoWidget({
    super.key,
    required this.caminho,
    this.tamanho = 96,
    this.iconeVazio = Icons.person,
    this.aoAlterar,
  });

  Future<void> abrirOpcoes(BuildContext context) async {
    final escolha = await showModalBottomSheet<String>(
      context: context,
      builder: (contextoMenu) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Tirar foto com a câmera'),
                onTap: () => Navigator.pop(contextoMenu, 'camera'),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Escolher da galeria'),
                onTap: () => Navigator.pop(contextoMenu, 'galeria'),
              ),
              if (caminho != null)
                ListTile(
                  leading: const Icon(Icons.delete_outline),
                  title: const Text('Remover foto'),
                  onTap: () => Navigator.pop(contextoMenu, 'remover'),
                ),
            ],
          ),
        );
      },
    );

    if (escolha == null || aoAlterar == null) {
      return;
    }
    if (escolha == 'remover') {
      aoAlterar!(null);
      return;
    }

    ImageSource origem = ImageSource.gallery;
    if (escolha == 'camera') {
      origem = ImageSource.camera;
    }
    final novoCaminho = await escolherFoto(origem);
    if (novoCaminho != null) {
      aoAlterar!(novoCaminho);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget conteudo;
    if (caminho != null && File(caminho!).existsSync()) {
      conteudo = Image.file(File(caminho!), width: tamanho, height: tamanho, fit: BoxFit.cover);
    } else {
      conteudo = Container(
        width: tamanho,
        height: tamanho,
        color: Colors.white10,
        child: Icon(iconeVazio, size: tamanho / 2),
      );
    }

    final foto = ClipRRect(borderRadius: BorderRadius.circular(12), child: conteudo);

    // Sem "aoAlterar", a foto é só para exibir.
    if (aoAlterar == null) {
      return foto;
    }

    return Column(
      children: [
        GestureDetector(onTap: () => abrirOpcoes(context), child: foto),
        TextButton.icon(
          onPressed: () => abrirOpcoes(context),
          icon: const Icon(Icons.add_a_photo_outlined),
          label: const Text('Alterar foto'),
        ),
      ],
    );
  }
}
