import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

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
