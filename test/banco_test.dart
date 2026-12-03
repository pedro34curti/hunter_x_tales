// Testes do banco local (SQLite em memória).
// Rodar com: flutter test
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hunter_x_tales/constants.dart';
import 'package:hunter_x_tales/database/database.dart';
import 'package:hunter_x_tales/repositories/campanha_repository.dart';
import 'package:hunter_x_tales/repositories/item_repository.dart';
import 'package:hunter_x_tales/repositories/personagem_repository.dart';
import 'package:hunter_x_tales/repositories/tecnica_repository.dart';
import 'package:hunter_x_tales/repositories/traco_repository.dart';
import 'package:hunter_x_tales/services/sync_service.dart';

void main() {
  late AppDatabase db;
  late CampanhaRepository campanhas;
  late PersonagemRepository personagens;
  late TecnicaRepository tecnicas;
  late TracoRepository tracos;
  late ItemRepository itens;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    campanhas = CampanhaRepository(db);
    personagens = PersonagemRepository(db);
    tecnicas = TecnicaRepository(db);
    tracos = TracoRepository(db);
    itens = ItemRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<String> criarPersonagem(String nome, String? campanhaId) {
    return personagens.criar(
      nome: nome,
      conceito: 'teste',
      tipoNen: tiposNen[0],
      campanhaId: campanhaId,
      atributo1: 1,
      atributo2: 2,
      atributo3: 3,
      atributo4: 4,
      pontosDesenvolvimento: 5,
      fotoPath: null,
    );
  }

  test('CRUD de campanha com contagem de personagens', () async {
    await campanhas.criar('Mesa 1', 'Ana', 'desc');
    var lista = await campanhas.listar();
    expect(lista.length, 1);
    expect(lista[0].campanha.syncStatus, statusPendente);

    final id = lista[0].campanha.id;
    await criarPersonagem('Gon', id);
    await criarPersonagem('Killua', id);
    lista = await campanhas.listar();
    expect(lista[0].totalPersonagens, 2);

    await campanhas.editar(id, 'Mesa Editada', 'Bia', 'nova');
    lista = await campanhas.listar();
    expect(lista[0].campanha.nome, 'Mesa Editada');
  });

  test('excluir campanha mantém os personagens sem campanha', () async {
    await campanhas.criar('Mesa', 'Ana', '');
    final id = (await campanhas.listar())[0].campanha.id;
    final personagemId = await criarPersonagem('Gon', id);

    await campanhas.excluir(id);

    expect(await campanhas.listar(), isEmpty);
    final p = await personagens.buscarPorId(personagemId);
    expect(p, isNotNull);
    expect(p!.campanhaId, isNull);
    expect(p.syncStatus, statusPendente);
  });

  test('busca e filtros de personagens', () async {
    await campanhas.criar('Mesa', 'Ana', '');
    final campanhaId = (await campanhas.listar())[0].campanha.id;
    await criarPersonagem('Gon Freecss', campanhaId);
    await criarPersonagem('Killua', null);

    expect((await personagens.listar(busca: 'gon')).length, 1);
    expect((await personagens.listar(campanhaId: campanhaId)).length, 1);
    expect((await personagens.listar(tipoNen: tiposNen[0])).length, 2);
    expect((await personagens.listar(tipoNen: tiposNen[1])).length, 0);
  });

  test('técnicas, itens e traços do personagem', () async {
    final pid = await criarPersonagem('Gon', null);

    await tecnicas.criar(pid, 'Jajanken', 'soco', 1, 2);
    var listaTecnicas = await tecnicas.listarDoPersonagem(pid);
    expect(listaTecnicas.length, 1);
    await tecnicas.alterarGrau(listaTecnicas[0].id, 3);
    listaTecnicas = await tecnicas.listarDoPersonagem(pid);
    expect(listaTecnicas[0].grau, 3);

    await itens.criar(pid, 'Vara de pescar', 1, '', null);
    var listaItens = await itens.listarDoPersonagem(pid);
    await itens.alterarQuantidade(listaItens[0].id, 4);
    listaItens = await itens.listarDoPersonagem(pid);
    expect(listaItens[0].quantidade, 4);

    await tracos.criar('Determinado', 'nunca desiste', '+1 em testes de vontade');
    final traco = (await tracos.listarCatalogo())[0];
    await tracos.associar(pid, traco.id);
    expect((await tracos.listarDoPersonagem(pid)).length, 1);
    await tracos.desassociar(pid, traco.id);
    expect((await tracos.listarDoPersonagem(pid)).length, 0);
    await tracos.associar(pid, traco.id); // reassociar reativa o vínculo
    expect((await tracos.listarDoPersonagem(pid)).length, 1);
  });

  test('excluir personagem exclui técnicas, itens e vínculos (exclusão lógica)', () async {
    final pid = await criarPersonagem('Gon', null);
    await tecnicas.criar(pid, 'Jajanken', '', 1, 0);
    await itens.criar(pid, 'Item', 1, '', null);
    await tracos.criar('Traço', '', '');
    final traco = (await tracos.listarCatalogo())[0];
    await tracos.associar(pid, traco.id);

    await personagens.excluir(pid);

    expect(await personagens.listar(), isEmpty);
    expect(await tecnicas.listarDoPersonagem(pid), isEmpty);
    expect(await itens.listarDoPersonagem(pid), isEmpty);
    expect(await tracos.listarDoPersonagem(pid), isEmpty);
    // O traço continua no catálogo.
    expect((await tracos.listarCatalogo()).length, 1);

    // A linha continua no banco, marcada com deleted_at e pendente, para sincronizar.
    final linha = await db.customSelect('SELECT deleted_at, sync_status FROM personagens').getSingle();
    expect(linha.data['deleted_at'], isNotNull);
    expect(linha.data['sync_status'], statusPendente);
  });

  test('sincronização: contar pendentes', () async {
    final sync = SyncService(db);
    await campanhas.criar('Mesa', 'Ana', '');
    await criarPersonagem('Gon', null);
    expect(await sync.contarPendentes(), 2);
  });

  test('sincronização (pull): a última alteração vence', () async {
    final sync = SyncService(db);
    await campanhas.criar('Versão local', 'Ana', '');
    final local = (await campanhas.listar())[0].campanha;

    // Registro remoto MAIS ANTIGO: deve ser ignorado.
    await sync.aplicarRegistroRemoto('campanhas', {
      'id': local.id,
      'user_id': 'u1',
      'nome': 'Versão antiga do servidor',
      'mestre': 'X',
      'descricao': '',
      'updated_at': local.updatedAt.subtract(const Duration(minutes: 5)).toIso8601String(),
      'deleted_at': null,
    });
    expect((await campanhas.listar())[0].campanha.nome, 'Versão local');

    // Registro remoto MAIS NOVO: substitui o local e fica sincronizado.
    await sync.aplicarRegistroRemoto('campanhas', {
      'id': local.id,
      'user_id': 'u1',
      'nome': 'Versão nova do servidor',
      'mestre': 'X',
      'descricao': '',
      'updated_at': '2099-01-01T00:00:00.000+00:00',
      'deleted_at': null,
    });
    final atualizada = (await campanhas.listar())[0].campanha;
    expect(atualizada.nome, 'Versão nova do servidor');
    expect(atualizada.syncStatus, statusSincronizado);

    // Registro novo vindo do servidor (outro aparelho) é inserido.
    await sync.aplicarRegistroRemoto('personagem_tracos', {
      'personagem_id': 'p1',
      'traco_id': 't1',
      'user_id': 'u1',
      'updated_at': '2099-01-01T00:00:00+00:00',
      'deleted_at': null,
    });
    final vinculos = await db.select(db.personagemTracos).get();
    expect(vinculos.length, 1);
    expect(vinculos[0].updatedAt.toUtc(), DateTime.utc(2099));
  });
}
