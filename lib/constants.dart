// Constantes do aplicativo. Tudo que pode mudar fica aqui, em um único lugar.

// ===== SUPABASE =====
// Copie os valores no painel do Supabase (Project Settings > API / API Keys):
//  - Project URL
//  - Publishable key (sb_publishable_...) ou, em projetos antigos, a chave "anon".
// NUNCA coloque a chave secreta / service_role aqui.
const String supabaseUrl = 'https://iyjlzhzhfezqodvtshii.supabase.co';
const String supabasePublishableKey = 'sb_publishable_ksY-FEP8Bd80wCVuJ7udtQ_eGCoWz8W';

// Se a URL estiver vazia, o app funciona só no modo local (sem login e sem sincronização).
bool get supabaseConfigurado => supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;

// ===== ATRIBUTOS =====
// ATENÇÃO: os documentos do trabalho não trazem os nomes dos atributos
// ("nomes conforme o livro de regras"). Troque os textos abaixo pelos nomes
// oficiais do livro de regras do Hunter x Tales.
const List<String> nomesAtributos = ['Atributo 1', 'Atributo 2', 'Atributo 3', 'Atributo 4'];

// ===== TIPOS DE NEN =====
// Lista baseada nos seis tipos de Nen da obra Hunter x Hunter.
// Confirme com o livro de regras do RPG e ajuste se for diferente.
const List<String> tiposNen = [
  'Intensificação',
  'Transformação',
  'Emissão',
  'Materialização',
  'Manipulação',
  'Especialização',
];

// ===== GRAUS DE PROFICIÊNCIA DAS TÉCNICAS =====
// O grau é salvo como número (1 a 5). Esta função devolve o nome.
String nomeDoGrau(int grau) {
  if (grau == 1) return 'Ruim';
  if (grau == 2) return 'Regular';
  if (grau == 3) return 'Bom';
  if (grau == 4) return 'Excelente';
  if (grau == 5) return 'Supremo';
  return 'Desconhecido';
}

// ===== SINCRONIZAÇÃO =====
const String statusPendente = 'pendente';
const String statusSincronizado = 'sincronizado';

// Nome do bucket do Supabase Storage onde ficam as fotos.
const String bucketFotos = 'fotos';
