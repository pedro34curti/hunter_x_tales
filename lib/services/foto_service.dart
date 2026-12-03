import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

// Usa o recurso nativo de CÂMERA e GALERIA (pacote image_picker).
// A foto escolhida é copiada para a pasta do app, para continuar
// disponível mesmo sem internet. Devolve o caminho do arquivo, ou null
// se o usuário cancelar.
Future<String?> escolherFoto(ImageSource origem) async {
  final picker = ImagePicker();
  final arquivo = await picker.pickImage(source: origem, maxWidth: 1024, imageQuality: 80);
  if (arquivo == null) {
    return null;
  }

  final pasta = await getApplicationDocumentsDirectory();
  final novoCaminho = p.join(pasta.path, '${const Uuid().v4()}.jpg');
  await File(arquivo.path).copy(novoCaminho);
  return novoCaminho;
}
