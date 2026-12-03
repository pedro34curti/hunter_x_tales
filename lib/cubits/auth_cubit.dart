import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../database/database.dart';

// ===== ESTADOS =====
abstract class AuthState {}

class AuthDeslogado extends AuthState {}

class AuthCarregando extends AuthState {}

class AuthLogado extends AuthState {
  final String email;
  AuthLogado(this.email);
}

class AuthErro extends AuthState {
  final String mensagem;
  AuthErro(this.mensagem);
}

// ===== CUBIT =====
// Login, cadastro e logout com o Supabase Auth (e-mail e senha).
// A sessão fica salva no aparelho, então depois do primeiro login
// o app abre normalmente mesmo sem internet.
class AuthCubit extends Cubit<AuthState> {
  final AppDatabase db;

  AuthCubit(this.db) : super(AuthDeslogado());

  SupabaseClient get supabase => Supabase.instance.client;

  void verificarSessao() {
    final usuario = supabase.auth.currentUser;
    if (usuario == null) {
      emit(AuthDeslogado());
    } else {
      emit(AuthLogado(usuario.email ?? ''));
    }
  }

  Future<void> entrar(String email, String senha) async {
    emit(AuthCarregando());
    try {
      await supabase.auth.signInWithPassword(email: email.trim(), password: senha);
      verificarSessao();
    } on AuthException catch (erro) {
      emit(AuthErro(erro.message));
    } catch (erro) {
      emit(AuthErro('Não foi possível entrar. Verifique a internet. ($erro)'));
    }
  }

    // Cria a conta e já entra no app (a confirmação de e-mail está desligada no Supabase).
  Future<void> cadastrar(String email, String senha) async {
    emit(AuthCarregando());
    try {
      await supabase.auth.signUp(email: email.trim(), password: senha);
      // Garante que o usuário fique logado logo após o cadastro.
      if (supabase.auth.currentSession == null) {
        await supabase.auth.signInWithPassword(email: email.trim(), password: senha);
      }
      verificarSessao();
    } on AuthException catch (erro) {
      emit(AuthErro(erro.message));
    } catch (erro) {
      emit(AuthErro('Não foi possível cadastrar. Verifique a internet. ($erro)'));
    }
  }

  // Sai da conta e apaga os dados locais, para o próximo usuário
  // do aparelho não ver as fichas de outra pessoa.
  Future<void> sair() async {
    try {
      await supabase.auth.signOut();
    } catch (erro) {
      // Mesmo sem internet a sessão local é removida.
    }
    await db.limparTudo();
    emit(AuthDeslogado());
  }
}
