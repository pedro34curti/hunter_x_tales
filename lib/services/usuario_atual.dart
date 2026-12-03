import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants.dart';

// Devolve o id do usuário logado no Supabase, ou null se não houver login
// (por exemplo, quando o Supabase ainda não foi configurado).
String? idDoUsuarioAtual() {
  if (!supabaseConfigurado) {
    return null;
  }
  final usuario = Supabase.instance.client.auth.currentUser;
  if (usuario == null) {
    return null;
  }
  return usuario.id;
}

// Data e hora atual em UTC. Usamos sempre UTC para comparar com o Supabase.
DateTime agoraUtc() {
  return DateTime.now().toUtc();
}
