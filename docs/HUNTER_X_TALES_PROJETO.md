# HUNTER X TALES — Briefing completo do projeto (para Claude Code)

> Este arquivo reúne tudo o que é preciso para construir o app: o pedido do Artur, as regras tiradas dos dois PDFs do trabalho (Documento de Requisitos e Entrega 2), o modelo de dados, o SQL do Supabase com RLS, a lógica de sincronização e o passo a passo para rodar **sem Android Studio** no Windows.
>
> Coloque este arquivo na raiz da pasta do projeto e peça ao Claude Code: *"Leia HUNTER_X_TALES_PROJETO.md e implemente o app seguindo as etapas da seção 14."*

---

## 0. Pontos em aberto (perguntar antes de inventar)

Os PDFs **não** trazem estes dados. Não invente; pergunte ao grupo:

1. **Nomes dos quatro atributos.** O Documento de Requisitos diz apenas "quatro colunas de atributo (nomes conforme o livro de regras)". Enquanto não houver resposta, use rótulos neutros "Atributo 1..4" centralizados em `lib/constants.dart`, para trocar em um único lugar.
2. **Regra de distribuição dos atributos e dos Pontos de Desenvolvimento** (total de pontos, mínimo e máximo por atributo, custo). Até ter a regra, valide apenas números inteiros ≥ 0.
3. **Lista oficial de tipos de Nen do RPG.** Sugestão (vem do anime/mangá, não do livro do RPG, então confirmar): Intensificação, Transformação, Emissão, Materialização, Manipulação, Especialização. Também em `constants.dart`.
4. **Cálculo do grau de proficiência / custo das técnicas.** O documento diz que os cálculos "entram como regras de negócio nos Cubits e podem ser ajustados conforme o livro de regras". Sem a regra, o grau é escolhido manualmente (1 a 5) e o custo é um número digitado.

---

## 1. Papel e regra principal

Você é um desenvolvedor Flutter/Dart. Desenvolva o **Hunter x Tales**, ficha digital de um RPG de mesa original ambientado no universo de Hunter x Hunter. Trabalho acadêmico de Desenvolvimento para Dispositivos Móveis (prof. Felipe Demarchi, AV3, grupos de até 3 pessoas).

**REGRA MAIS IMPORTANTE: FAÇA TUDO DA MANEIRA MAIS SIMPLES POSSÍVEL.** O código será explicado por estudantes que estão aprendendo Flutter.

Regras de código:

1. Código simples e explícito, nomes claros (em português, como nos requisitos).
2. Sem abstrações, heranças, interfaces ou classes genéricas desnecessárias.
3. Sem padrões de projeto complexos, sem injeção de dependência elaborada (nada de get_it).
4. Prefira `if/else`, laços `for` e funções nomeadas a encadeamentos funcionais e lambdas longas.
5. Não use recursos avançados do Dart só para economizar linhas.
6. Funções pequenas, mas sem criar dezenas de arquivos para coisas simples.
7. Comentários curtos em português explicando a lógica importante.
8. Nada de dados fictícios no lugar de operações reais, nada de botão sem função, nada de sincronização simulada.
9. Não ignore erros de compilação; rode `flutter analyze` ao fim de cada etapa.
10. Não adicione dependências além das listadas na seção 3.

---

## 2. Requisitos de avaliação (Entrega 2)

Apresentação: demonstração do app rodando + explicação direto no código, **sem slides**, **máximo 10 minutos**, **todos os integrantes** explicam trechos do código.

Roteiro obrigatório da apresentação:
1. Demonstração do aplicativo.
2. Arquitetura e gerenciamento dos estados.
3. Camada de dados e comunicação com API, demonstrando Offline-first.
4. Recurso nativo do dispositivo utilizado.

Critérios:

| Critério | Pontos |
|---|---|
| Quatro CRUDs funcionais (cadastro, listagem, edição, exclusão) | 1,5 |
| Uso de Cubit e telas construídas a partir dos estados | 1,5 |
| Offline-first: alterações locais + API, sincronismo mesmo usando offline | 1,5 |
| Pelo menos um recurso nativo do dispositivo | 1,0 |
| Individual: clareza e conhecimento ao explicar o código | 3,0 |

Implementar **cinco** CRUDs (acima do mínimo de quatro).

---

## 3. Tecnologias (somente estas)

Dependências de produção:
- `flutter_bloc` (Cubit)
- `drift` + `drift_flutter` (SQLite) — `drift_flutter` abre o banco no Android sem configuração extra
- `supabase_flutter` (Auth, PostgREST, Storage)
- `connectivity_plus`
- `image_picker`
- `uuid` (ids gerados no aparelho)
- `path_provider` + `path` (copiar fotos para a pasta do app)
- `shared_preferences` (guardar a data da última sincronização) — opcional; pode-se usar uma tabela simples no Drift no lugar

Dev:
- `drift_dev`, `build_runner`

Use sempre as versões estáveis mais recentes (`flutter pub add ...`). Verifique a documentação atual de cada pacote, porque APIs mudam.

Observação: a partir do Flutter 3.47, os widgets Material são importados de `package:material_ui/material_ui.dart` (o `flutter create` já gera assim); `package:flutter/material.dart` ficou descontinuado.

Gerar o código do Drift: `dart run build_runner build --delete-conflicting-outputs`.

Opcional citado no documento (não obrigatório): `share_plus` para compartilhar a ficha. Só adicione se sobrar tempo.

---

## 4. Funcionalidades (5 CRUDs)

### 4.1 Campanha
- Campos: nome, mestre, descrição.
- Listagem das mesas **com contagem de personagens**.
- Detalhe da campanha mostrando os personagens vinculados.
- Editar e excluir.
- **Ao excluir, os personagens continuam existindo, com `campanha_id = null`.**

### 4.2 Personagem
- Formulário **em etapas** (o documento cita: conceito, atributos, tipo de Nen, foto). Um `Stepper` simples do Flutter atende.
- Campos: nome, conceito, tipo de Nen, quatro atributos, pontos de desenvolvimento, foto, campanha (opcional).
- Listagem com **busca por nome** e **filtro por campanha ou tipo de Nen**.
- Editar ficha e redistribuir Pontos de Desenvolvimento.
- Excluir o personagem **junto com suas técnicas e itens** (exclusão lógica em cascata) e os vínculos de traços.
- Ficha completa com abas: Geral (dados + atributos + Nen), Técnicas, Traços, Inventário.

### 4.3 Técnica de Nen (Hatsu)
- Pertence a um personagem. Campos: nome, descrição, grau (1 a 5), custo.
- Graus: 1 Ruim, 2 Regular, 3 Bom, 4 Excelente, 5 Supremo.
- Listagem dentro da ficha; editar texto, evoluir grau, alterar custo; excluir.

### 4.4 Traço
- Catálogo global: nome, descrição, efeito.
- CRUD do catálogo.
- Associar/desassociar traços ao personagem pela tabela `personagem_traco`. Um traço pode estar em vários personagens.

### 4.5 Item
- Inventário por personagem: nome, quantidade, descrição, foto opcional.
- Adicionar, listar, editar, ajustar quantidade (botões + e −), excluir.
- Foto por câmera ou galeria.

Fluxo principal: criar Campanha → criar Personagem nela → adicionar Técnicas, Traços e Itens.

---

## 5. Modelo de dados

Personagem no centro. Seis tabelas.

| Relacionamento | Cardinalidade | Regra |
|---|---|---|
| Campanha → Personagem | 1:N | `campanha_id` opcional |
| Personagem → TecnicaNen | 1:N | técnica pertence a um personagem |
| Personagem → Item | 1:N | item pertence a um personagem |
| Personagem ↔ Traco | N:N | tabela `personagem_traco`, chave composta |

Todas as tabelas têm `id` UUID gerado no aparelho (exceto `personagem_traco`, que usa a chave composta) e os campos de controle:

- `user_id` (texto, id do usuário do Supabase)
- `updated_at` (data/hora em UTC)
- `deleted_at` (data/hora, nulo quando ativo) — **exclusão lógica**
- `sync_status` (texto: `'pendente'` ou `'sincronizado'`)

### 5.1 Tabelas Drift (`lib/database/database.dart`)

```dart
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

class Campanhas extends Table {
  TextColumn get id => text()();
  TextColumn get nome => text()();
  TextColumn get mestre => text()();
  TextColumn get descricao => text().withDefault(const Constant(''))();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

class Personagens extends Table {
  TextColumn get id => text()();
  TextColumn get campanhaId => text().nullable()(); // opcional
  TextColumn get nome => text()();
  TextColumn get conceito => text().withDefault(const Constant(''))();
  TextColumn get tipoNen => text()();
  IntColumn get atributo1 => integer().withDefault(const Constant(0))();
  IntColumn get atributo2 => integer().withDefault(const Constant(0))();
  IntColumn get atributo3 => integer().withDefault(const Constant(0))();
  IntColumn get atributo4 => integer().withDefault(const Constant(0))();
  IntColumn get pontosDesenvolvimento => integer().withDefault(const Constant(0))();
  TextColumn get fotoPath => text().nullable()();   // caminho local
  TextColumn get fotoUrl => text().nullable()();    // caminho no Supabase Storage
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

class TecnicasNen extends Table {
  TextColumn get id => text()();
  TextColumn get personagemId => text()();
  TextColumn get nome => text()();
  TextColumn get descricao => text().withDefault(const Constant(''))();
  IntColumn get grau => integer().withDefault(const Constant(1))(); // 1..5
  IntColumn get custo => integer().withDefault(const Constant(0))();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {id};
}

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

class PersonagemTracos extends Table {
  TextColumn get personagemId => text()();
  TextColumn get tracoId => text()();
  TextColumn get userId => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pendente'))();

  @override
  Set<Column> get primaryKey => {personagemId, tracoId};
}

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

@DriftDatabase(tables: [Campanhas, Personagens, TecnicasNen, Tracos, PersonagemTracos, Itens])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'hunter_x_tales'));

  @override
  int get schemaVersion => 1;
}
```

Observações:
- `fotoUrl` foi acrescentado ao lado de `fotoPath` para guardar onde a foto ficou no Storage (outro aparelho precisa baixar a foto por essa URL/caminho). É o mínimo necessário para "enviar as imagens ao Supabase Storage".
- As chaves estrangeiras não precisam de `references()` no Drift: como a exclusão é lógica, a "cascata" é feita no repositório (marcar `deleted_at` nos filhos). Isso também facilita a sincronização fora de ordem.
- **Todas as consultas de tela filtram `deleted_at IS NULL`.**

### 5.2 Consultas importantes
- Campanhas com contagem de personagens: `LEFT JOIN personagens ... WHERE personagens.deleted_at IS NULL GROUP BY campanhas.id` (pode ser feito com `customSelect` e SQL legível).
- Personagens: filtro por nome (`LIKE '%texto%'`), por `campanha_id` e por `tipo_nen`.
- Traços do personagem: `JOIN personagem_tracos` onde o vínculo e o traço não estão excluídos.

---

## 6. Arquitetura

**Tela → Cubit → Repositório → Banco (Drift) / Supabase**

```
lib/
  main.dart            // inicializa Supabase, banco, repositórios, sync
  app.dart             // MaterialApp, tema escuro, BlocProviders
  constants.dart       // nomes dos atributos, tipos de Nen, graus, URL/anon key do Supabase
  database/database.dart (+ database.g.dart gerado)
  repositories/
    campanha_repository.dart
    personagem_repository.dart
    tecnica_repository.dart
    traco_repository.dart
    item_repository.dart
  services/
    sync_service.dart  // push + pull com o Supabase
    foto_service.dart  // image_picker + copiar para pasta do app + upload
  cubits/
    campanha_cubit.dart
    personagem_cubit.dart
    tecnica_cubit.dart
    traco_cubit.dart
    item_cubit.dart
    sync_cubit.dart
    auth_cubit.dart
  screens/
    login_screen.dart
    home_screen.dart
    campanhas_screen.dart, campanha_form_screen.dart, campanha_detalhe_screen.dart
    personagens_screen.dart, personagem_form_screen.dart, ficha_screen.dart
    tecnica_form_screen.dart
    tracos_screen.dart, traco_form_screen.dart
    item_form_screen.dart
    configuracoes_screen.dart
  widgets/
    foto_widget.dart, estado_vazio.dart, estado_erro.dart
```

- Repositórios criados uma vez em `main.dart` e passados com `RepositoryProvider` (ou pelo construtor). Sem get_it.
- O repositório só lê/grava no **SQLite**. Quem fala com o Supabase é o `SyncService`. Telas nunca esperam a rede.

### 6.1 Estados do Cubit (simples)

Para cada entidade, um único arquivo com o Cubit e seus estados:

```dart
abstract class CampanhaState {}
class CampanhaInicial extends CampanhaState {}
class CampanhaCarregando extends CampanhaState {}
class CampanhaCarregada extends CampanhaState {
  final List<CampanhaComContagem> campanhas;
  CampanhaCarregada(this.campanhas);
}
class CampanhaErro extends CampanhaState {
  final String mensagem;
  CampanhaErro(this.mensagem);
}
```

(Uma classe base pequena para os estados é o padrão do próprio flutter_bloc e é fácil de explicar.)

A tela usa `BlocBuilder` e trata, conforme o documento:

| Estado | Tela |
|---|---|
| Carregando | `CircularProgressIndicator` |
| Carregado com dados | lista/ficha |
| Carregado vazio | mensagem + botão "Criar o primeiro" |
| Erro | mensagem + botão "Tentar de novo" |
| Pendente de sincronização | ícone discreto (`Icons.cloud_upload_outlined`) no item da lista + aviso de modo offline |

Use `BlocListener` para SnackBar e `Navigator.pop` após salvar/remover.

O Cubit contém a regra de negócio (ex.: validar grau 1..5, validar quantidade ≥ 0, validar atributos) e chama o repositório; depois recarrega a lista.

Cubits: `CampanhaCubit`, `PersonagemCubit`, `TecnicaCubit`, `TracoCubit`, `ItemCubit`, `SyncCubit` (estados: Parado, Sincronizando, Sincronizado(data), Offline, Erro(mensagem)) e `AuthCubit` (Deslogado, Logado, Erro).

### 6.2 Exemplo de repositório (padrão para todos)

```dart
class CampanhaRepository {
  final AppDatabase db;
  CampanhaRepository(this.db);

  String? get _userId => Supabase.instance.client.auth.currentUser?.id;

  Future<void> criar(String nome, String mestre, String descricao) async {
    await db.into(db.campanhas).insert(CampanhasCompanion.insert(
      id: const Uuid().v4(),
      nome: nome,
      mestre: mestre,
      descricao: Value(descricao),
      userId: Value(_userId),
      updatedAt: DateTime.now().toUtc(),
      syncStatus: const Value('pendente'),
    ));
  }

  // Exclusão lógica: marca deleted_at e deixa pendente para sincronizar.
  Future<void> excluir(String id) async {
    final agora = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.update(db.campanhas)..where((c) => c.id.equals(id))).write(
        CampanhasCompanion(deletedAt: Value(agora), updatedAt: Value(agora), syncStatus: const Value('pendente')),
      );
      // Personagens da campanha ficam sem campanha (não são excluídos).
      await (db.update(db.personagens)..where((p) => p.campanhaId.equals(id))).write(
        PersonagensCompanion(campanhaId: const Value(null), updatedAt: Value(agora), syncStatus: const Value('pendente')),
      );
    });
  }
}
```

Toda escrita: `updated_at = agora (UTC)` e `sync_status = 'pendente'`.

Exclusão de personagem: marcar `deleted_at` no personagem, nas técnicas, nos itens e nos vínculos `personagem_tracos` dele, numa transação.

Exclusão de traço do catálogo: marcar `deleted_at` no traço e nos vínculos dele.

---

## 7. Offline-first e sincronização

Os cinco passos do Documento de Requisitos:

1. Toda leitura vem do SQLite.
2. Toda escrita grava primeiro no SQLite com `sync_status = 'pendente'`.
3. Ao detectar conexão (`connectivity_plus`), envia os pendentes para a API e marca `sincronizado`.
4. Depois baixa da nuvem o que mudou desde a última sincronização.
5. Conflito: **a última alteração vence**, comparando `updated_at`.

Quando sincronizar: ao abrir o app (após login), quando a conexão volta, e pelo botão "Sincronizar agora".

`connectivity_plus` só diz se há rede; **a sincronização real é a chamada ao Supabase**. Se a chamada falhar, capture o erro, deixe os registros como `pendente` e mostre o estado de erro/offline.

### 7.1 Ordem
Push e pull na ordem: `campanhas` → `personagens` → `tecnicas_nen` → `tracos` → `personagem_tracos` → `itens`.

### 7.2 Push (enviar)
Para cada tabela, na ordem:
1. Buscar linhas com `sync_status = 'pendente'` (inclui as com `deleted_at`).
2. Se tiver foto local sem `foto_url` (ou foto trocada), fazer upload no Storage primeiro e gravar `foto_url`.
3. Converter para mapa com nomes de coluna snake_case do Postgres e `user_id` do usuário logado.
4. `upsert` no Supabase (`onConflict: 'id'`, ou `'personagem_id,traco_id'` na associativa).
5. Se deu certo, marcar a linha local como `sincronizado`. Se deu erro, deixa `pendente` e segue.

Para respeitar "última alteração vence" no servidor sem lógica complexa: antes do upsert, pode-se ler o `updated_at` remoto da linha e só enviar se o local for mais novo. Alternativa mais simples (e aceitável): o trigger SQL da seção 8.3 ignora updates mais velhos.

### 7.3 Pull (receber)
1. Ler `ultima_sync` (SharedPreferences; na primeira vez, `1970-01-01`).
2. Para cada tabela, na ordem: `select * where updated_at > ultima_sync`.
3. Para cada linha remota: buscar a local pelo id.
   - Não existe localmente → inserir como `sincronizado`.
   - Existe e `remota.updated_at > local.updated_at` → sobrescrever local como `sincronizado`.
   - Existe e a local é mais nova (ainda pendente) → manter a local; ela sobe no próximo push.
4. Se a linha remota tem `foto_url` e não há arquivo local, baixar a foto para a pasta do app e preencher `foto_path`.
5. Salvar `ultima_sync = horário do início desta sincronização` (guardar o início evita perder alterações que chegaram durante a sync).

### 7.4 Escuta da conexão
```dart
Connectivity().onConnectivityChanged.listen((resultados) {
  if (!resultados.contains(ConnectivityResult.none)) {
    syncCubit.sincronizar();
  }
});
```
(Confira a assinatura atual do `connectivity_plus`; nas versões recentes o evento é uma `List<ConnectivityResult>`.)

O `SyncCubit` não deve rodar duas sincronizações ao mesmo tempo (um `bool sincronizando` resolve).

Após uma sincronização, os Cubits das listas recarregam (ex.: a `HomeScreen` chama `carregar()` nos Cubits ou as telas usam `BlocListener<SyncCubit>`). Alternativa: usar `watch()` do Drift (stream) nos repositórios, como o documento sugere ("consultas em formato de stream que alimentam os Cubits"). Escolha uma das duas e mantenha simples.

---

## 8. Supabase

### 8.1 O que configurar (passo a passo)
1. Criar conta e projeto em supabase.com.
2. **SQL Editor** → colar e executar o SQL da seção 8.2.
3. **Authentication → Providers → Email**: habilitado. Para a apresentação, pode-se desligar "Confirm email" para testar mais rápido.
4. **Storage**: o SQL já cria o bucket `fotos` (privado) e as políticas.
5. **Project Settings → API**: copiar **Project URL** e **anon/publishable key** para `lib/constants.dart`:
   ```dart
   const supabaseUrl = 'https://SEU-PROJETO.supabase.co';
   const supabaseAnonKey = 'SUA-ANON-KEY';
   ```
   **Nunca** usar a `service_role` key no app.
6. Não declarar a sincronização como concluída sem testar com credenciais reais.

### 8.2 SQL (tabelas, RLS, Storage)

```sql
-- ===== TABELAS (espelho do SQLite) =====
create table public.campanhas (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  nome text not null,
  mestre text not null,
  descricao text not null default '',
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.personagens (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  campanha_id uuid references public.campanhas(id) on delete set null,
  nome text not null,
  conceito text not null default '',
  tipo_nen text not null,
  atributo_1 int not null default 0,
  atributo_2 int not null default 0,
  atributo_3 int not null default 0,
  atributo_4 int not null default 0,
  pontos_desenvolvimento int not null default 0,
  foto_url text,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.tecnicas_nen (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  personagem_id uuid not null references public.personagens(id) on delete cascade,
  nome text not null,
  descricao text not null default '',
  grau int not null default 1 check (grau between 1 and 5),
  custo int not null default 0,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.tracos (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  nome text not null,
  descricao text not null default '',
  efeito text not null default '',
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

create table public.personagem_tracos (
  personagem_id uuid not null references public.personagens(id) on delete cascade,
  traco_id uuid not null references public.tracos(id) on delete cascade,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz,
  primary key (personagem_id, traco_id)
);

create table public.itens (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  personagem_id uuid not null references public.personagens(id) on delete cascade,
  nome text not null,
  quantidade int not null default 1 check (quantidade >= 0),
  descricao text not null default '',
  foto_url text,
  updated_at timestamptz not null default now(),
  deleted_at timestamptz
);

-- Índices para o pull por updated_at
create index on public.campanhas (user_id, updated_at);
create index on public.personagens (user_id, updated_at);
create index on public.tecnicas_nen (user_id, updated_at);
create index on public.tracos (user_id, updated_at);
create index on public.personagem_tracos (user_id, updated_at);
create index on public.itens (user_id, updated_at);

-- ===== "ÚLTIMA ALTERAÇÃO VENCE" no servidor =====
-- Se chegar um update mais velho que o registro atual, ele é ignorado.
create or replace function public.ultima_alteracao_vence()
returns trigger language plpgsql as $$
begin
  if new.updated_at < old.updated_at then
    return null; -- ignora a atualização antiga
  end if;
  return new;
end;
$$;

create trigger t_campanhas before update on public.campanhas for each row execute function public.ultima_alteracao_vence();
create trigger t_personagens before update on public.personagens for each row execute function public.ultima_alteracao_vence();
create trigger t_tecnicas before update on public.tecnicas_nen for each row execute function public.ultima_alteracao_vence();
create trigger t_tracos before update on public.tracos for each row execute function public.ultima_alteracao_vence();
create trigger t_personagem_tracos before update on public.personagem_tracos for each row execute function public.ultima_alteracao_vence();
create trigger t_itens before update on public.itens for each row execute function public.ultima_alteracao_vence();

-- ===== RLS: cada usuário só acessa os próprios registros =====
alter table public.campanhas enable row level security;
alter table public.personagens enable row level security;
alter table public.tecnicas_nen enable row level security;
alter table public.tracos enable row level security;
alter table public.personagem_tracos enable row level security;
alter table public.itens enable row level security;

create policy "dono" on public.campanhas for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.personagens for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.tecnicas_nen for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.tracos for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.personagem_tracos for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "dono" on public.itens for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- ===== STORAGE: bucket privado "fotos", pasta por usuário =====
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', false)
on conflict (id) do nothing;

-- Caminho do arquivo: <user_id>/<nome-do-arquivo>.jpg
create policy "fotos_select" on storage.objects for select to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos_insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos_update" on storage.objects for update to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos_delete" on storage.objects for delete to authenticated
  using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
```

Notas:
- No Supabase, `foto_url` guarda o **caminho no bucket** (ex.: `uid/abc.jpg`). Como o bucket é privado, para baixar use `storage.from('fotos').download(caminho)`.
- `sync_status` existe só no SQLite (no servidor tudo está sincronizado por definição). `foto_path` também é só local.
- Se o push de um filho chegar antes do pai (FK), o upsert falha; por isso a ordem da seção 7.1 importa. Registros que falharem ficam pendentes e vão na próxima rodada.
- Verifique na documentação atual do Supabase se a sintaxe das políticas do Storage mudou.

### 8.3 Autenticação no app
- `Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey)` no `main()`.
- Tela de login com e-mail/senha: `signUp`, `signInWithPassword`, `signOut`.
- A sessão fica salva pelo próprio supabase_flutter, então o app abre offline se o usuário já logou antes.
- **Decisão sugerida para offline:** se não houver sessão e não houver internet, mostrar a tela de login com aviso. Depois do primeiro login, tudo funciona offline.
- Ao sair (logout), sugerir limpar o banco local ou filtrar por `user_id` para um usuário não ver dados de outro no mesmo aparelho. O mais simples: filtrar tudo por `user_id` do usuário atual.

---

## 9. Câmera e galeria (recurso nativo)

`foto_service.dart`:

```dart
Future<String?> escolherFoto(ImageSource origem) async {
  final picker = ImagePicker();
  final arquivo = await picker.pickImage(source: origem, maxWidth: 1024, imageQuality: 80);
  if (arquivo == null) return null; // usuário cancelou

  // Copia para a pasta do app para a foto continuar disponível offline.
  final pasta = await getApplicationDocumentsDirectory();
  final novoCaminho = p.join(pasta.path, '${const Uuid().v4()}.jpg');
  await File(arquivo.path).copy(novoCaminho);
  return novoCaminho;
}
```

- Na ficha e no item: botão que abre um `showModalBottomSheet` com "Câmera", "Galeria" e "Remover foto".
- Mostrar com `Image.file(File(fotoPath))`; sem foto, um ícone/placeholder.
- Trocar ou remover foto marca o registro como `pendente` e limpa `foto_url` (para subir a nova).
- Upload na sincronização: `storage.from('fotos').upload('$userId/$id.jpg', File(fotoPath), fileOptions: FileOptions(upsert: true))`.

Permissões Android: o `image_picker` atual usa o seletor de fotos do sistema e normalmente **não** precisa de permissão de leitura de armazenamento. Para a câmera, conferir na documentação do pacote se é preciso declarar `<uses-permission android:name="android.permission.CAMERA"/>` (só é obrigatório se outro pacote declarar a permissão). Adicionar `<uses-permission android:name="android.permission.INTERNET"/>` no `AndroidManifest.xml` principal (o de `main`, não só o de `debug`), senão o Supabase não funciona no APK de release.

No emulador, a câmera funciona com a câmera virtual (cena 3D) ou a webcam do computador, configurável no AVD.

---

## 10. Interface

- Tema escuro inspirado em Hunter x Hunter: fundo quase preto, verde (cor clássica da Licença Hunter/Gon) como cor principal e um dourado/laranja de destaque. Use `ColorScheme.fromSeed(seedColor: Colors.green, brightness: Brightness.dark)` para manter simples.
- Componentes padrão do Material 3: `Scaffold`, `AppBar`, `ListView`, `Card`, `ListTile`, `TextFormField`, `DropdownButtonFormField`, `Stepper`, `TabBar`, `FloatingActionButton`.
- Poucas animações e decorações.

Telas:
- **Login** (entrar / criar conta).
- **Início**: botões grandes para Campanhas, Personagens, Catálogo de Traços, Configurações, e o status da sincronização com botão "Sincronizar agora" (ícone de nuvem no AppBar também serve).
- **Campanhas**: lista com contagem → detalhe com personagens vinculados → formulário.
- **Personagens**: campo de busca, filtro por campanha e por tipo de Nen, lista com foto miniatura e ícone de pendente.
- **Formulário de personagem**: `Stepper` com 4 passos (Conceito/nome/campanha → Atributos e Pontos de Desenvolvimento → Tipo de Nen → Foto).
- **Ficha**: `TabBar` com Geral, Técnicas, Traços, Inventário.
- **Catálogo de Traços**: CRUD + na aba Traços da ficha, botão "Adicionar traço" que abre lista do catálogo para vincular; deslizar ou botão para desvincular.
- **Configurações**: e-mail logado, última sincronização, quantidade de pendentes, botão Sair.

Confirmar exclusões com `AlertDialog`.

---

## 11. Como rodar no Windows sem Android Studio

Você precisa de: Git, Flutter SDK, VS Code com a extensão Flutter, um JDK e as Android command-line tools.
Todos os comandos abaixo são para o **PowerShell**. Os nomes dos pacotes do `winget` e as versões
do Android SDK podem mudar; confira com `winget search <nome>`, `sdkmanager --list` e `flutter doctor`.

**11.1 Git, JDK e VS Code**

```powershell
winget install --id Git.Git -e
winget install --id Microsoft.OpenJDK.17 -e        # o flutter doctor avisa se precisar de outra versão
winget install --id Microsoft.VisualStudioCode -e
```

No VS Code, instale a extensão **Flutter** (ela instala a extensão Dart junto).

**11.2 Flutter SDK**

Baixe o zip do Flutter (canal stable, Windows) em https://docs.flutter.dev/get-started/install/windows
e extraia em `C:\src\flutter` (evite `C:\Program Files`, que exige permissão de administrador). Depois:

```powershell
# Adiciona o Flutter ao PATH do seu usuário (feche e abra o PowerShell depois)
[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "User") + ";C:\src\flutter\bin", "User")
```

**11.3 Android command-line tools (no lugar do Android Studio)**

1. Em https://developer.android.com/studio, na parte **"Command line tools only"**, baixe o zip para Windows.
2. Crie a pasta `%LOCALAPPDATA%\Android\Sdk\cmdline-tools\latest` e extraia o **conteúdo** da pasta
   `cmdline-tools` do zip dentro dela (tem que existir `...\cmdline-tools\latest\bin\sdkmanager.bat`).
3. Configure as variáveis de ambiente:

```powershell
$sdk = "$env:LOCALAPPDATA\Android\Sdk"
[Environment]::SetEnvironmentVariable("ANDROID_HOME", $sdk, "User")
[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "User") + ";$sdk\cmdline-tools\latest\bin;$sdk\platform-tools;$sdk\emulator", "User")
```

Feche e abra o PowerShell, e instale os pacotes do SDK (use as versões que o `flutter doctor` pedir):

```powershell
sdkmanager "platform-tools" "platforms;android-36" "build-tools;36.0.0" "emulator" "system-images;android-36;google_apis;x86_64"
flutter config --android-sdk "$env:LOCALAPPDATA\Android\Sdk"
flutter doctor --android-licenses
flutter doctor
```

Ignore os avisos do `flutter doctor` sobre "Android Studio" e "Visual Studio": eles não são necessários
para rodar no Android.

**11.4 Emulador (ou celular)**

O emulador precisa de virtualização: ative a virtualização na BIOS e, em
"Ativar ou desativar recursos do Windows", marque **Plataforma do Hipervisor do Windows**
(Windows Hypervisor Platform) e reinicie. A imagem `x86_64` serve para PCs Intel e AMD.

```powershell
avdmanager create avd -n pixel -k "system-images;android-36;google_apis;x86_64" -d pixel_7
flutter emulators --launch pixel
```

Alternativa sem emulador: num celular Android, ative **Opções do desenvolvedor > Depuração USB**,
conecte no cabo USB e confira com `flutter devices`. (Alguns celulares precisam do driver USB do fabricante.)

**11.5 Rodar o projeto**

Extraia o zip numa pasta sem espaços nem acentos no caminho (ex.: `C:\projetos\hunter_x_tales`) e rode:

```powershell
cd C:\projetos\hunter_x_tales
flutter pub get
flutter run
```

O arquivo `lib/database/database.g.dart` já vem gerado. Se você alterar as tabelas em
`lib/database/database.dart`, gere de novo com:

```powershell
dart run build_runner build --delete-conflicting-outputs
```

Sem configurar o Supabase o app já funciona em **modo local** (todos os CRUDs, fotos, SQLite).
Login e sincronização exigem o seção 8.

---

## 12. Regras de desenvolvimento (checklist)

1. Solução mais simples que funcione.
2. Sem abstrações desnecessárias.
3. Sem dados fictícios no lugar de operações reais.
4. Nenhum botão sem função.
5. Sem erros de compilação (`flutter analyze` limpo).
6. Não inventar regras do RPG (ver seção 0).
7. Não adicionar dependências fora da seção 3.
8. SQLite é a fonte das telas; Supabase só na sincronização.
9. Não simular sincronização.
10. Testar cada etapa antes de seguir.

---

## 13. Como testar a parte offline (roteiro para a apresentação)

1. Com internet, logar e sincronizar.
2. Ligar o modo avião no emulador/celular.
3. Criar uma campanha, um personagem com foto, uma técnica, vincular um traço, adicionar um item, editar e excluir algo. Tudo aparece na hora, com ícone de pendente.
4. Mostrar no Supabase (Table Editor) que nada chegou ainda.
5. Desligar o modo avião → a sincronização dispara sozinha (connectivity_plus) → ícones de pendente somem.
6. Atualizar o Table Editor: registros chegaram, excluídos têm `deleted_at` preenchido, foto está no bucket `fotos`.
7. Editar um registro direto no Supabase (mudar `updated_at` para agora) e tocar "Sincronizar agora": a alteração aparece no app (pull + última alteração vence).

---

## 14. Ordem de desenvolvimento

Para cada etapa: explicar brevemente, listar arquivos, implementar, rodar `flutter analyze`, corrigir, explicar o que foi feito e como testar no emulador.

1. **Preparação**: `flutter create --org com.huntertales --platforms android hunter_x_tales`, dependências, tema, `main.dart`/`app.dart`, navegação, tela inicial.
2. **Banco**: tabelas Drift da seção 5.1, gerar código, testar persistência.
3. **CRUDs**: Campanhas → Personagens → Técnicas → Traços (+ associação) → Itens, cada um com repositório, Cubit e telas.
4. **Ficha**: abas, atributos, técnicas, traços, inventário integrados.
5. **Supabase**: `constants.dart`, inicialização, login/cadastro/logout, SQL da seção 8.2.
6. **Offline-first**: `SyncService` + `SyncCubit`, gatilhos (abrir app, conexão voltou, botão), roteiro da seção 13.
7. **Recurso nativo**: câmera e galeria em personagem e item, upload/download de fotos.
8. **Finalização**: corrigir erros, testar todos os CRUDs, sincronização e navegação no emulador; README curto com o que configurar.

**Importante: não fique só planejando. Depois de analisar, implemente.**

---

## 15. Resultado final

App Android funcional com campanhas, personagens, técnicas de Nen, traços e inventário; cinco CRUDs; Cubit; SQLite via Drift; sincronização real com Supabase (Auth, PostgREST, Storage, RLS); câmera e galeria. Código simples, direto e fácil de explicar por estudantes.
