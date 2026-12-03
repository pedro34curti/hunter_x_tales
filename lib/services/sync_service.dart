import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../constants.dart';
import '../database/database.dart';
import 'usuario_atual.dart';

// =====================================================================
// SERVIÇO DE SINCRONIZAÇÃO (offline-first)
//
// 1) ENVIO (push): lê os registros com sync_status = 'pendente' no SQLite
//    e faz "upsert" no Supabase. Se der certo, marca como 'sincronizado'.
//    Se der erro, o registro continua pendente e tenta de novo depois.
// 2) RECEBIMENTO (pull): busca no Supabase os registros alterados depois
//    da última sincronização e grava no SQLite.
//    Conflito: "a última alteração vence" (compara updated_at).
//
// As colunas têm o MESMO nome no SQLite e no Supabase, por isso a mesma
// função serve para todas as tabelas.
// =====================================================================
class SyncService {
  final AppDatabase db;

  SyncService(this.db);

  // Ordem de dependência: primeiro os "pais", depois os "filhos".
  final List<String> tabelas = ['campanhas', 'personagens', 'tecnicas_nen', 'tracos', 'personagem_tracos', 'itens'];

  SupabaseClient get supabase => Supabase.instance.client;

  // Executa a sincronização completa. Lança uma exceção se algo der errado.
  Future<void> sincronizar() async {
    final userId = idDoUsuarioAtual();
    if (userId == null) {
      throw Exception('Faça login para sincronizar.');
    }

    // Guardamos o horário do início para usar como "última sincronização".
    final inicio = agoraUtc();

    // 1) Envio
    int falhas = 0;
    for (final tabela in tabelas) {
      falhas = falhas + await enviarPendentes(tabela, userId);
    }

    // 2) Recebimento
    final ultimaSync = await lerUltimaSync(userId);
    for (final tabela in tabelas) {
      await receberAlteracoes(tabela, ultimaSync);
    }

    if (falhas > 0) {
      throw Exception('$falhas registro(s) não foram enviados. Eles continuam pendentes.');
    }

    await salvarUltimaSync(userId, inicio);
  }

  // ===================== ENVIO (PUSH) =====================

  // Envia os registros pendentes de uma tabela. Devolve quantos falharam.
  Future<int> enviarPendentes(String tabela, String userId) async {
    final linhas = await db
        .customSelect('SELECT * FROM $tabela WHERE sync_status = ?', variables: [Variable.withString(statusPendente)])
        .get();

    int falhas = 0;
    for (final linha in linhas) {
      try {
        // Copia os dados da linha para um mapa que podemos alterar.
        final dados = Map<String, dynamic>.from(linha.data);

        // Personagens e itens podem ter foto: envia a foto antes do registro.
        if (tabela == 'personagens' || tabela == 'itens') {
          await enviarFotoSeNecessario(tabela, dados, userId);
        }

        // Campos que só existem no aparelho não vão para o Supabase.
        dados.remove('sync_status');
        dados.remove('foto_path');
        dados['user_id'] = userId;

        await supabase.from(tabela).upsert(dados, onConflict: chaveDaTabela(tabela));

        // Deu certo: marca como sincronizado.
        // Só marca se o registro não foi alterado de novo durante o envio (mesmo updated_at).
        await db.customUpdate(
          'UPDATE $tabela SET sync_status = ?, user_id = ? '
          'WHERE ${condicaoDaChave(tabela)} AND updated_at = ?',
          variables: [
            Variable.withString(statusSincronizado),
            Variable.withString(userId),
            ...valoresDaChave(tabela, dados),
            Variable.withString(dados['updated_at'] as String),
          ],
          updates: {},
        );
      } catch (erro) {
        // O registro continua pendente e será enviado na próxima vez.
        falhas = falhas + 1;
      }
    }
    return falhas;
  }

  // Se o registro tem foto local que ainda não está no Storage, faz o upload.
  Future<void> enviarFotoSeNecessario(String tabela, Map<String, dynamic> dados, String userId) async {
    final fotoPath = dados['foto_path'] as String?;
    final fotoUrl = dados['foto_url'] as String?;

    if (fotoPath == null) {
      return; // sem foto
    }
    if (fotoUrl != null) {
      return; // já foi enviada antes
    }
    final arquivo = File(fotoPath);
    if (!arquivo.existsSync()) {
      return;
    }

    // Caminho no bucket: <user_id>/<nome-do-arquivo>.jpg (exigido pelas políticas de RLS)
    final caminhoNoBucket = '$userId/${p.basename(fotoPath)}';
    await supabase.storage
        .from(bucketFotos)
        .upload(caminhoNoBucket, arquivo, fileOptions: const FileOptions(upsert: true));

    dados['foto_url'] = caminhoNoBucket;
    await db.customUpdate(
      'UPDATE $tabela SET foto_url = ? WHERE id = ?',
      variables: [Variable.withString(caminhoNoBucket), Variable.withString(dados['id'] as String)],
      updates: {},
    );
  }

  // ===================== RECEBIMENTO (PULL) =====================

  Future<void> receberAlteracoes(String tabela, DateTime ultimaSync) async {
    final List<Map<String, dynamic>> remotos = await supabase
        .from(tabela)
        .select()
        .gt('updated_at', ultimaSync.toIso8601String());

    for (final remoto in remotos) {
      await aplicarRegistroRemoto(tabela, remoto);
    }
  }

  // Grava no SQLite um registro que veio do Supabase,
  // seguindo a regra "a última alteração vence".
  Future<void> aplicarRegistroRemoto(String tabela, Map<String, dynamic> remoto) async {
    // Procura o mesmo registro no banco local.
    final linhaLocal = await db
        .customSelect(
          'SELECT * FROM $tabela WHERE ${condicaoDaChave(tabela)}',
          variables: valoresDaChave(tabela, remoto),
        )
        .getSingleOrNull();

    Map<String, dynamic>? local;
    if (linhaLocal != null) {
      local = linhaLocal.data;
      final dataLocal = DateTime.parse(local['updated_at'] as String);
      final dataRemota = DateTime.parse(remoto['updated_at'] as String);
      if (!dataRemota.isAfter(dataLocal)) {
        return; // a versão do aparelho é igual ou mais nova: mantém a local
      }
    }

    // A versão remota é mais nova (ou o registro não existe no aparelho).
    final valores = Map<String, dynamic>.from(remoto);
    valores['sync_status'] = statusSincronizado;
    if (tabela == 'personagens' || tabela == 'itens') {
      valores['foto_path'] = await baixarFotoSeNecessario(remoto, local);
    }

    // Monta: INSERT OR REPLACE INTO tabela (col1, col2, ...) VALUES (?, ?, ...)
    final colunas = valores.keys.toList();
    final interrogacoes = <String>[];
    final variaveis = <Variable>[];
    for (final coluna in colunas) {
      interrogacoes.add('?');
      variaveis.add(paraVariavel(valores[coluna]));
    }
    await db.customInsert(
      'INSERT OR REPLACE INTO $tabela (${colunas.join(', ')}) VALUES (${interrogacoes.join(', ')})',
      variables: variaveis,
    );
  }

  // Devolve o caminho local da foto de um registro remoto, baixando-a se preciso.
  Future<String?> baixarFotoSeNecessario(Map<String, dynamic> remoto, Map<String, dynamic>? local) async {
    final fotoUrl = remoto['foto_url'] as String?;
    if (fotoUrl == null) {
      return null; // o registro remoto não tem foto
    }

    // Se o aparelho já tem essa mesma foto, reaproveita.
    if (local != null && local['foto_url'] == fotoUrl && local['foto_path'] != null) {
      final caminhoLocal = local['foto_path'] as String;
      if (File(caminhoLocal).existsSync()) {
        return caminhoLocal;
      }
    }

    try {
      final bytes = await supabase.storage.from(bucketFotos).download(fotoUrl);
      final pasta = await getApplicationDocumentsDirectory();
      final caminho = p.join(pasta.path, '${const Uuid().v4()}.jpg');
      await File(caminho).writeAsBytes(bytes);
      return caminho;
    } catch (erro) {
      return null; // sem a foto, mas os dados do registro continuam válidos
    }
  }

  // ===================== AUXILIARES =====================

  // Coluna(s) da chave primária de cada tabela.
  String chaveDaTabela(String tabela) {
    if (tabela == 'personagem_tracos') {
      return 'personagem_id,traco_id';
    }
    return 'id';
  }

  String condicaoDaChave(String tabela) {
    if (tabela == 'personagem_tracos') {
      return 'personagem_id = ? AND traco_id = ?';
    }
    return 'id = ?';
  }

  List<Variable> valoresDaChave(String tabela, Map<String, dynamic> dados) {
    if (tabela == 'personagem_tracos') {
      return [Variable.withString(dados['personagem_id'] as String), Variable.withString(dados['traco_id'] as String)];
    }
    return [Variable.withString(dados['id'] as String)];
  }

  // Converte um valor vindo do Supabase em uma variável do SQLite.
  Variable paraVariavel(dynamic valor) {
    if (valor == null) {
      return const Variable(null);
    }
    if (valor is int) {
      return Variable.withInt(valor);
    }
    return Variable.withString(valor.toString());
  }

  // Quantidade de registros esperando para serem enviados.
  Future<int> contarPendentes() async {
    int total = 0;
    for (final tabela in tabelas) {
      final linha = await db
          .customSelect(
            'SELECT COUNT(*) AS total FROM $tabela WHERE sync_status = ?',
            variables: [Variable.withString(statusPendente)],
          )
          .getSingle();
      total = total + linha.read<int>('total');
    }
    return total;
  }

  // A data da última sincronização fica salva no aparelho (por usuário).
  Future<DateTime> lerUltimaSync(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString('ultima_sync_$userId');
    if (texto == null) {
      return DateTime.utc(1970); // primeira vez: busca tudo
    }
    return DateTime.parse(texto);
  }

  Future<void> salvarUltimaSync(String userId, DateTime data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('ultima_sync_$userId', data.toIso8601String());
  }

  Future<DateTime?> ultimaSyncDoUsuarioAtual() async {
    final userId = idDoUsuarioAtual();
    if (userId == null) {
      return null;
    }
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString('ultima_sync_$userId');
    if (texto == null) {
      return null;
    }
    return DateTime.parse(texto);
  }
}
