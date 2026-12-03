import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../cubits/campanha_cubit.dart';
import '../cubits/personagem_cubit.dart';
import '../cubits/sync_cubit.dart';
import '../cubits/traco_cubit.dart';
import 'campanhas_screen.dart';
import 'configuracoes_screen.dart';
import 'personagens_screen.dart';
import 'tracos_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Carrega os dados locais (SQLite). A tela nunca espera a internet.
    recarregarListas();

    // Sincroniza ao abrir o app e passa a observar a conexão.
    if (supabaseConfigurado) {
      final syncCubit = context.read<SyncCubit>();
      syncCubit.escutarConexao();
      syncCubit.sincronizar();
    }
  }

  void recarregarListas() {
    context.read<CampanhaCubit>().carregar();
    context.read<PersonagemCubit>().carregar();
    context.read<TracoCubit>().carregar();
  }

  void abrir(Widget tela) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => tela));
  }

  @override
  Widget build(BuildContext context) {
    // O BlocListener reage às mudanças da sincronização:
    // quando termina, recarrega as listas com os dados que vieram da nuvem.
    return BlocListener<SyncCubit, SyncState>(
      listener: (context, state) {
        if (state is SyncConcluido) {
          recarregarListas();
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sincronização concluída')));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Hunter x Tales')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const CartaoSincronizacao(),
            const SizedBox(height: 16),
            BotaoMenu(
              icone: Icons.flag_outlined,
              titulo: 'Campanhas',
              subtitulo: 'Mesas de jogo e seus personagens',
              aoTocar: () => abrir(const CampanhasScreen()),
            ),
            BotaoMenu(
              icone: Icons.person_outline,
              titulo: 'Personagens',
              subtitulo: 'Fichas, Nen, técnicas, traços e inventário',
              aoTocar: () => abrir(const PersonagensScreen()),
            ),
            BotaoMenu(
              icone: Icons.style_outlined,
              titulo: 'Catálogo de Traços',
              subtitulo: 'Traços que podem ser dados aos personagens',
              aoTocar: () => abrir(const TracosScreen()),
            ),
            BotaoMenu(
              icone: Icons.settings_outlined,
              titulo: 'Configurações',
              subtitulo: 'Conta, sincronização e dados locais',
              aoTocar: () => abrir(const ConfiguracoesScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

class BotaoMenu extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String subtitulo;
  final VoidCallback aoTocar;

  const BotaoMenu({
    super.key,
    required this.icone,
    required this.titulo,
    required this.subtitulo,
    required this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Icon(icone, size: 32, color: Theme.of(context).colorScheme.secondary),
        title: Text(titulo, style: const TextStyle(fontSize: 18)),
        subtitle: Text(subtitulo),
        trailing: const Icon(Icons.chevron_right),
        onTap: aoTocar,
      ),
    );
  }
}

// Mostra o estado da sincronização e o botão "Sincronizar agora".
class CartaoSincronizacao extends StatelessWidget {
  const CartaoSincronizacao({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SyncCubit, SyncState>(
      builder: (context, state) {
        IconData icone = Icons.cloud_outlined;
        String texto = 'Toque em sincronizar para enviar e receber dados.';

        if (!supabaseConfigurado) {
          icone = Icons.phone_android;
          texto = 'Modo local: o Supabase ainda não foi configurado. Os dados ficam só no aparelho.';
        } else if (state is SyncSincronizando) {
          icone = Icons.sync;
          texto = 'Sincronizando...';
        } else if (state is SyncConcluido) {
          icone = Icons.cloud_done_outlined;
          texto = 'Sincronizado às ${formatarHora(state.quando)}.';
        } else if (state is SyncOffline) {
          icone = Icons.cloud_off_outlined;
          texto = 'Modo offline: as alterações ficam salvas no aparelho e sobem quando a internet voltar.';
        } else if (state is SyncErro) {
          icone = Icons.error_outline;
          texto = state.mensagem;
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icone),
                    const SizedBox(width: 12),
                    Expanded(child: Text(texto)),
                  ],
                ),
                if (supabaseConfigurado) const SizedBox(height: 12),
                if (supabaseConfigurado)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: state is SyncSincronizando ? null : () => context.read<SyncCubit>().sincronizar(),
                      icon: const Icon(Icons.sync),
                      label: const Text('Sincronizar agora'),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

String formatarHora(DateTime data) {
  final hora = data.hour.toString().padLeft(2, '0');
  final minuto = data.minute.toString().padLeft(2, '0');
  return '$hora:$minuto';
}
