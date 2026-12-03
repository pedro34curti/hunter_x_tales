import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/auth_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formulario = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  void entrar() {
    if (formulario.currentState!.validate()) {
      context.read<AuthCubit>().entrar(emailController.text, senhaController.text);
    }
  }

  void cadastrar() {
    if (formulario.currentState!.validate()) {
      context.read<AuthCubit>().cadastrar(emailController.text, senhaController.text);
    }
  }

  String? validarEmail(String? valor) {
    if (valor == null || !valor.contains('@')) {
      return 'Informe um e-mail válido';
    }
    return null;
  }

  String? validarSenha(String? valor) {
    if (valor == null || valor.length < 6) {
      return 'A senha precisa ter pelo menos 6 caracteres';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: formulario,
              child: Column(
                children: [
                  Icon(Icons.auto_stories, size: 72, color: Theme.of(context).colorScheme.secondary),
                  const SizedBox(height: 8),
                  Text('Hunter x Tales', style: Theme.of(context).textTheme.headlineMedium),
                  const Text('Ficha digital de personagem'),
                  const SizedBox(height: 32),
                  TextFormField(
                    controller: emailController,
                    decoration: const InputDecoration(labelText: 'E-mail'),
                    keyboardType: TextInputType.emailAddress,
                    validator: validarEmail,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: senhaController,
                    decoration: const InputDecoration(labelText: 'Senha'),
                    obscureText: true,
                    validator: validarSenha,
                  ),
                  const SizedBox(height: 24),
                  // O BlocBuilder redesenha esta parte conforme o estado do login.
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      if (state is AuthCarregando) {
                        return const CircularProgressIndicator();
                      }
                      return Column(
                        children: [
                          if (state is AuthErro)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Text(state.mensagem, style: const TextStyle(color: Colors.redAccent)),
                            ),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(onPressed: entrar, child: const Text('Entrar')),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(onPressed: cadastrar, child: const Text('Criar conta')),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'O primeiro login precisa de internet. Depois disso o app funciona offline.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
