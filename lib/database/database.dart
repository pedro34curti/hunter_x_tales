import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

// Arquivo gerado automaticamente pelo comando:
// dart run build_runner build --delete-conflicting-outputs
part 'database.g.dart';

// =====================================================================
// TABELAS
// Cada classe abaixo vira uma tabela no SQLite.
// Todas têm os campos de controle de sincronização:
//   user_id, updated_at, deleted_at e sync_status.
// Os nomes das colunas no SQLite são iguais aos do Supabase.
// =====================================================================

@DataClassName('Campanha')
class Campanhas extends Table {
  TextColumn get id => text()(); // UUID gerado no aparelho
  TextColumn get nome => text()();
  TextColumn get mestre => text()();
  TextColumn get descricao => text().withDefault(const Constant(''))();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()(); // exclusão lógica
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Personagem')
class Personagens extends Table {
  TextColumn get id => text()();
  TextColumn get campanhaId => text().nullable()(); // personagem pode não ter campanha
  TextColumn get nome => text()();
  TextColumn get conceito => text().withDefault(const Constant(''))();
  TextColumn get tipoNen => text()();
  IntColumn get atributo1 => integer().named('atributo_1').withDefault(const Constant(0))();
  IntColumn get atributo2 => integer().named('atributo_2').withDefault(const Constant(0))();
  IntColumn get atributo3 => integer().named('atributo_3').withDefault(const Constant(0))();
  IntColumn get atributo4 => integer().named('atributo_4').withDefault(const Constant(0))();
  IntColumn get pontosDesenvolvimento => integer().withDefault(const Constant(0))();
  TextColumn get fotoPath => text().nullable()(); // caminho da foto no aparelho
  TextColumn get fotoUrl => text().nullable()(); // caminho da foto no Supabase Storage
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TecnicaNen')
class TecnicasNen extends Table {
  TextColumn get id => text()();
  TextColumn get personagemId => text()();
  TextColumn get nome => text()();
  TextColumn get descricao => text().withDefault(const Constant(''))();
  IntColumn get grau => integer().withDefault(const Constant(1))(); // 1 (Ruim) a 5 (Supremo)
  IntColumn get custo => integer().withDefault(const Constant(0))();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Traco')
class Tracos extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text()();
  TextColumn get descricao => text().withDefault(const Constant(''))();
  TextColumn get efeito => text().withDefault(const Constant(''))();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

// Tabela associativa: liga personagens e traços (relação N para N).
@DataClassName('PersonagemTraco')
class PersonagemTracos extends Table {
  TextColumn get personagemId => text()();
  TextColumn get tracoId => text()();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  // Chave composta: o mesmo traço só aparece uma vez para cada personagem.
  @override
  Set<Column> get primaryKey => {personagemId, tracoId};
}

@DataClassName('Item')
class Itens extends Table {
  TextColumn get id => text()();
  TextColumn get personagemId => text()();
  TextColumn get nome => text()();
  IntColumn get quantidade => integer().withDefault(const Constant(1))();
  TextColumn get descricao => text().withDefault(const Constant(''))();
  TextColumn get fotoPath => text().nullable()();
  TextColumn get fotoUrl => text().nullable()();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

// =====================================================================
// BANCO DE DADOS
// =====================================================================

@DriftDatabase(tables: [Campanhas, Personagens, TecnicasNen, Tracos, PersonagemTracos, Itens])
class AppDatabase extends _$AppDatabase {
  // No app usamos o arquivo "hunter_x_tales.sqlite".
  // Nos testes passamos um banco em memória.
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'hunter_x_tales'));

  @override
  int get schemaVersion => 1;

  // Apaga todos os dados locais (usado ao sair da conta).
  Future<void> limparTudo() async {
    await transaction(() async {
      await delete(personagemTracos).go();
      await delete(tecnicasNen).go();
      await delete(itens).go();
      await delete(tracos).go();
      await delete(personagens).go();
      await delete(campanhas).go();
    });
  }
}
