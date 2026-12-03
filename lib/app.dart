import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'constants.dart';
import 'cubits/auth_cubit.dart';
import 'cubits/campanha_cubit.dart';
import 'cubits/personagem_cubit.dart';
import 'cubits/sync_cubit.dart';
import 'cubits/traco_cubit.dart';
import 'database/database.dart';
import 'repositories/campanha_repository.dart';
import 'repositories/item_repository.dart';
import 'repositories/personagem_repository.dart';
import 'repositories/tecnica_repository.dart';
import 'repositories/traco_repository.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/sync_service.dart';

class HunterXTalesApp extends StatelessWidget {
  final AppDatabase db;

  const HunterXTalesApp({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    // Criamos os repositórios uma única vez e disponibilizamos para as telas.
    final campanhaRepository = CampanhaRepository(db);
    final personagemRepository = PersonagemRepository(db);
    final tecnicaRepository = TecnicaRepository(db);
    final tracoRepository = TracoRepository(db);
    final itemRepository = ItemRepository(db);
    final syncService = SyncService(db);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: campanhaRepository),
        RepositoryProvider.value(value: personagemRepository),
        RepositoryProvider.value(value: tecnicaRepository),
        RepositoryProvider.value(value: tracoRepository),
        RepositoryProvider.value(value: itemRepository),
        RepositoryProvider.value(value: syncService),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => CampanhaCubit(campanhaRepository)),
          BlocProvider(create: (_) => PersonagemCubit(personagemRepository)),
          BlocProvider(create: (_) => TracoCubit(tracoRepository)),
          BlocProvider(create: (_) => SyncCubit(syncService)),
          BlocProvider(create: (_) => AuthCubit(db)),
        ],
        child: MaterialApp(
          title: 'Hunter x Tales',
          debugShowCheckedModeBanner: false,
          theme: criarTema(),
          home: const TelaInicial(),
        ),
      ),
    );
  }
}

// Tema escuro inspirado em Hunter x Hunter: fundo escuro, verde e dourado.
ThemeData criarTema() {
  final cores = ColorScheme.fromSeed(
    seedColor: const Color(0xFF2E7D32), // verde
    brightness: Brightness.dark,
    secondary: const Color(0xFFFFB300), // dourado
  );
  return ThemeData(
    colorScheme: cores,
    scaffoldBackgroundColor: const Color(0xFF101412),
    appBarTheme: const AppBarTheme(centerTitle: true),
    inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
  );
}

// Decide a primeira tela: login (se o Supabase estiver configurado e
// ninguém estiver logado) ou a tela inicial do app.
class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  @override
  void initState() {
    super.initState();
    if (supabaseConfigurado) {
      context.read<AuthCubit>().verificarSessao();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Modo local: sem Supabase configurado, vai direto para o app.
    if (!supabaseConfigurado) {
      return const HomeScreen();
    }

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthLogado) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
