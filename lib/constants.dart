const String supabaseUrl = 'https://iyjlzhzhfezqodvtshii.supabase.co';
const String supabasePublishableKey = 'sb_publishable_ksY-FEP8Bd80wCVuJ7udtQ_eGCoWz8W';

bool get supabaseConfigurado => supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;

// ATRIBUTOS 
const List<String> nomesAtributos = ['Atributo Força', 'Atributo Destreza', 'Atributo Vigor', 'Atributo Sabedoria'];

// TIPOS DE NEN 
// Confirme com o livro de regras do RPG e ajuste se for diferente.
const List<String> tiposNen = [
  'Intensificação',
  'Transformação',
  'Emissão',
  'Materialização',
  'Manipulação',
  'Especialização',
];

// GRAUS DE PROFICIÊNCIA DAS TÉCNICAS
// O grau é salvo como número (1 a 5). Esta função devolve o nome.
String nomeDoGrau(int grau) {
  if (grau == 1) return 'Ruim';
  if (grau == 2) return 'Regular';
  if (grau == 3) return 'Bom';
  if (grau == 4) return 'Excelente';
  if (grau == 5) return 'Supremo';
  return 'Desconhecido';
}

// SINCRONIZAÇÃO
const String statusPendente = 'pendente';
const String statusSincronizado = 'sincronizado';

// Nome do bucket do Supabase Storage onde ficam as fotos.
const String bucketFotos = 'fotos';
