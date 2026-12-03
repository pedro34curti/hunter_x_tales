import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../cubits/auth_cubit.dart';
import '../services/sync_service.dart';
import '../widgets/estados.dart';

class ConfiguracoesScreen extends StatefulWidget {
  const ConfiguracoesScreen({super.key});

  @override
  State<ConfiguracoesScreen> createState() => _ConfiguracoesScreenState();
}

class _ConfiguracoesScreenState extends State<ConfiguracoesScreen> {
  int pendentes = 0;
  DateTime? ultimaSync;

  @override
  void initState() {
    super.initState();
    carregarInformacoes();
  }

  Future<void> carregarInformacoes() async {
    final service = context.read<SyncService>();
    final total = await service.contarPendentes();
    DateTime? data;
    if (supabaseConfigurado) {
      data = await service.ultimaSyncDoUsuarioAtual();
    }
    setState(() {
      pendentes = total;
      ultimaSync = data;
    });
  }

  Future<void> sair() async {
    String aviso = 'Os dados locais deste aparelho serão apagados. Eles continuam salvos no Supabase.';
    if (pendentes > 0) {
      aviso =
          'ATENÇÃO: há $pendentes alteração(ões) ainda não sincronizada(s), que serão perdidas. '
          'Sincronize antes de sair.';
    }
    final ok = await confirmar(context, 'Sair da conta', aviso);
    if (!ok || !mounted) {
      return;
    }
    await context.read<AuthCubit>().sair();
    if (mounted) {
      // Volta para a primeira tela (que vai mostrar o login).
      Navigator.popUntil(context, (rota) => rota.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    String textoUltimaSync = 'Nunca';
    if (ultimaSync != null) {
      textoUltimaSync = ultimaSync!.toLocal().toString().substring(0, 16);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          if (!supabaseConfigurado)
            const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Modo local'),
              subtitle: Text(
                'Preencha supabaseUrl e supabasePublishableKey em lib/constants.dart para ativar login e sincronização.',
              ),
            ),
          if (supabaseConfigurado)
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                String email = '-';
                if (state is AuthLogado) {
                  email = state.email;
                }
                return ListTile(
                  leading: const Icon(Icons.account_circle),
                  title: const Text('Conta'),
                  subtitle: Text(email),
                );
              },
            ),
          ListTile(
            leading: const Icon(Icons.cloud_upload_outlined),
            title: const Text('Alterações pendentes'),
            subtitle: Text('$pendentes registro(s) aguardando envio'),
            trailing: IconButton(icon: const Icon(Icons.refresh), onPressed: carregarInformacoes),
          ),
          if (supabaseConfigurado)
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Última sincronização'),
              subtitle: Text(textoUltimaSync),
            ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.rule),
            title: Text('Regras do RPG'),
            subtitle: Text('Os nomes dos atributos e os tipos de Nen ficam em lib/constants.dart.'),
          ),
          if (supabaseConfigurado)
            Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                onPressed: sair,
                icon: const Icon(Icons.logout),
                label: const Text('Sair da conta'),
              ),
            ),
        ],
      ),
    );
  }
}
