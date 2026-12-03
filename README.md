# Hunter x Tales

Ficha digital de personagem para o RPG de mesa Hunter x Tales.
Trabalho final (AV3) de Desenvolvimento para Dispositivos Móveis.

Flutter + Cubit (flutter_bloc) + Drift/SQLite + Supabase + connectivity_plus + image_picker.

---

## 1. Rodar o app (Windows, sem Android Studio)

Você precisa de: Git, Flutter SDK, VS Code com a extensão Flutter, um JDK e as Android command-line tools.
Todos os comandos abaixo são para o **PowerShell**. Os nomes dos pacotes do `winget` e as versões
do Android SDK podem mudar; confira com `winget search <nome>`, `sdkmanager --list` e `flutter doctor`.

**1.1 Git, JDK e VS Code**

```powershell
winget install --id Git.Git -e
winget install --id Microsoft.OpenJDK.17 -e        # o flutter doctor avisa se precisar de outra versão
winget install --id Microsoft.VisualStudioCode -e
```

No VS Code, instale a extensão **Flutter** (ela instala a extensão Dart junto).

**1.2 Flutter SDK**

Baixe o zip do Flutter (canal stable, Windows) em https://docs.flutter.dev/get-started/install/windows
e extraia em `C:\src\flutter` (evite `C:\Program Files`, que exige permissão de administrador). Depois:

```powershell
# Adiciona o Flutter ao PATH do seu usuário (feche e abra o PowerShell depois)
[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "User") + ";C:\src\flutter\bin", "User")
```

**1.3 Android command-line tools (no lugar do Android Studio)**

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

**1.4 Emulador (ou celular)**

O emulador precisa de virtualização: ative a virtualização na BIOS e, em
"Ativar ou desativar recursos do Windows", marque **Plataforma do Hipervisor do Windows**
(Windows Hypervisor Platform) e reinicie. A imagem `x86_64` serve para PCs Intel e AMD.

```powershell
avdmanager create avd -n pixel -k "system-images;android-36;google_apis;x86_64" -d pixel_7
flutter emulators --launch pixel
```

Alternativa sem emulador: num celular Android, ative **Opções do desenvolvedor > Depuração USB**,
conecte no cabo USB e confira com `flutter devices`. (Alguns celulares precisam do driver USB do fabricante.)

**1.5 Rodar o projeto**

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
Login e sincronização exigem o passo 2.

---

## 2. Configurar o Supabase

1. Crie uma conta e um projeto em https://supabase.com.
2. Abra **SQL Editor**, cole todo o arquivo `supabase/schema.sql` e clique em **Run**.
   Ele cria as 6 tabelas, as regras de RLS (cada usuário só vê os próprios registros),
   a regra "última alteração vence" e o bucket `fotos` do Storage com as políticas.
3. Em **Authentication > Sign In / Providers > Email**, deixe o login por e-mail ativo.
   Para testar mais rápido, você pode desligar a confirmação de e-mail ("Confirm email").
4. Em **Project Settings > API Keys** (ou Data API), copie a **Project URL** e a **Publishable key**
   (em projetos antigos, a chave "anon") e cole em `lib/constants.dart`:

   ```dart
   const String supabaseUrl = 'https://SEU-PROJETO.supabase.co';
   const String supabasePublishableKey = 'sb_publishable_...';
   ```

   Nunca use a chave secreta / `service_role` no app.
5. Rode o app de novo (`flutter run`). Vai aparecer a tela de login: crie uma conta.

Os nomes dos menus do painel do Supabase mudam de tempos em tempos; se não achar, procure por "API keys".

---

## 3. Antes de entregar: regras do RPG

Os documentos do trabalho não trazem estes dados, então eles **não foram inventados**.
Ajuste em `lib/constants.dart`:

- `nomesAtributos`: os nomes oficiais dos 4 atributos (hoje: "Atributo 1..4").
- `tiposNen`: lista de tipos de Nen (hoje: os 6 tipos da obra Hunter x Hunter; confirme com o livro).
- Regra de distribuição de pontos: hoje o app só impede valores negativos. Se o livro tiver
  limite de pontos, acrescente em `validarPontos()` no arquivo `lib/cubits/personagem_cubit.dart`.

---

## 4. Onde está cada coisa (para a apresentação)

Fluxo: **Tela → Cubit → Repositório → Banco (Drift/SQLite)**. O Supabase só é usado pelo serviço de sincronização.

```
lib/
  main.dart                 inicializa Supabase (se configurado) e o banco
  app.dart                  tema, providers dos repositórios e Cubits, decide login/início
  constants.dart            chaves do Supabase, atributos, tipos de Nen, graus
  database/database.dart    as 6 tabelas do Drift (+ campos de sincronização)
  repositories/             CRUD no SQLite (uma classe por entidade)
  cubits/                   estados e regras de negócio (um Cubit por entidade + Sync + Auth)
  services/sync_service.dart   envio (push) e recebimento (pull) com o Supabase
  services/foto_service.dart   câmera e galeria (image_picker)
  screens/                  telas
  widgets/                  estados (carregando, vazio, erro), ícone de pendente, foto
supabase/schema.sql         tabelas, RLS e Storage no Supabase
test/                       testes automáticos (flutter test)
```

Roteiro sugerido (10 min, todos falam):

1. **Demonstração**: criar campanha → personagem (formulário em etapas, com foto) → técnica, traço e item na ficha.
2. **Arquitetura e estados**: abrir `cubits/campanha_cubit.dart` (estados Inicial/Carregando/Carregada/Erro)
   e `screens/campanhas_screen.dart` (BlocBuilder trocando a tela conforme o estado).
3. **Dados, API e offline-first**: `repositories/campanha_repository.dart` (grava no SQLite com
   `sync_status = 'pendente'` e exclusão lógica com `deleted_at`) e `services/sync_service.dart`
   (push, pull e "última alteração vence"). `cubits/sync_cubit.dart` mostra os 3 gatilhos:
   abrir o app, conexão voltou (connectivity_plus) e botão "Sincronizar agora".
4. **Recurso nativo**: `services/foto_service.dart` e `widgets/foto_widget.dart` (câmera/galeria).

Como demonstrar o offline:

1. Com internet, faça login e sincronize.
2. Ligue o modo avião. Crie, edite e exclua registros: tudo funciona e aparece o ícone amarelo de pendente.
3. Mostre no Supabase (Table Editor) que nada chegou.
4. Desligue o modo avião: a sincronização roda sozinha e os ícones somem.
5. Atualize o Table Editor: os registros chegaram; os excluídos têm `deleted_at` preenchido; as fotos estão no bucket `fotos`.

---

## 5. Testes

```bash
flutter test
```

- `test/banco_test.dart`: CRUDs, exclusão de campanha (personagens ficam sem campanha), exclusão em cascata
  do personagem, associação de traços, contagem de pendentes e a regra "última alteração vence" no recebimento.
- `test/telas_test.dart`: abre o app e percorre campanha → personagem → ficha → técnica → inventário.

O envio real ao Supabase só pode ser testado com um projeto Supabase configurado (passo 2).

---

## 6. Decisões de simplicidade

- Uma classe de Cubit + 4 estados por entidade, sem bibliotecas extras de injeção de dependência.
- Exclusão lógica (`deleted_at`) em todas as tabelas, para a exclusão offline chegar à nuvem.
- As colunas têm o mesmo nome no SQLite e no Supabase, então uma única função de sincronização serve para todas as tabelas.
- `foto_path` (caminho no aparelho) e `sync_status` existem só no SQLite. `foto_url` guarda o caminho da foto no Storage.
- Ao sair da conta, os dados locais são apagados, para outra pessoa no mesmo aparelho não ver as fichas.
- Este projeto usa Flutter 3.50, em que os widgets Material são importados de `package:material_ui/material_ui.dart`
  (o antigo `package:flutter/material.dart` foi descontinuado). Se usar uma versão mais antiga do Flutter, troque o import.
