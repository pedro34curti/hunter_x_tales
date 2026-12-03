import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'constants.dart';
import 'database/database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Supabase somente se as chaves foram preenchidas em constants.dart.
  if (supabaseConfigurado) {
    await Supabase.initialize(url: supabaseUrl, publishableKey: supabasePublishableKey);
  }

  // Abre (ou cria) o banco SQLite local.
  final db = AppDatabase();

  runApp(HunterXTalesApp(db: db));
}
