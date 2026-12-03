import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants.dart';
import '../services/sync_service.dart';

// ===== ESTADOS =====
abstract class SyncState {}

class SyncParado extends SyncState {}

class SyncSincronizando extends SyncState {}

class SyncConcluido extends SyncState {
  final DateTime quando;
  SyncConcluido(this.quando);
}

class SyncOffline extends SyncState {}

class SyncErro extends SyncState {
  final String mensagem;
  SyncErro(this.mensagem);
}

// ===== CUBIT =====
// Controla quando a sincronização acontece:
//  - ao abrir o app (depois do login),
//  - quando a conexão volta (connectivity_plus),
//  - quando o usuário toca em "Sincronizar agora".
class SyncCubit extends Cubit<SyncState> {
  final SyncService service;
  StreamSubscription<List<ConnectivityResult>>? escutaConexao;
  bool sincronizando = false;

  SyncCubit(this.service) : super(SyncParado());

  // Começa a observar mudanças na conexão.
  void escutarConexao() {
    escutaConexao?.cancel();
    escutaConexao = Connectivity().onConnectivityChanged.listen(aoMudarConexao);
  }

  void aoMudarConexao(List<ConnectivityResult> resultados) {
    if (resultados.contains(ConnectivityResult.none)) {
      emit(SyncOffline());
    } else {
      // A internet voltou: sincroniza automaticamente.
      sincronizar();
    }
  }

  Future<void> sincronizar() async {
    if (!supabaseConfigurado) {
      emit(SyncErro('Supabase não configurado. Preencha lib/constants.dart (veja o README).'));
      return;
    }
    if (sincronizando) {
      return; // evita duas sincronizações ao mesmo tempo
    }

    // Sem nenhuma rede não adianta tentar: os dados ficam salvos no aparelho.
    final conexao = await Connectivity().checkConnectivity();
    if (conexao.contains(ConnectivityResult.none)) {
      emit(SyncOffline());
      return;
    }

    sincronizando = true;
    emit(SyncSincronizando());
    try {
      await service.sincronizar();
      emit(SyncConcluido(DateTime.now()));
    } catch (erro) {
      emit(SyncErro('Falha na sincronização: $erro'));
    }
    sincronizando = false;
  }

  @override
  Future<void> close() {
    escutaConexao?.cancel();
    return super.close();
  }
}
