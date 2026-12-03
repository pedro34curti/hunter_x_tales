// Teste de interface: abre o app (modo local, sem Supabase) e percorre
// o fluxo principal: criar campanha -> criar personagem -> ficha -> técnica.
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hunter_x_tales/app.dart';
import 'package:hunter_x_tales/database/database.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('fluxo principal do app', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;

    // Espera as operações do banco (que são assíncronas de verdade).
    Future<void> esperar() async {
      for (int i = 0; i < 5; i++) {
        await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
        await tester.pump();
      }
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(HunterXTalesApp(db: db));
    await esperar();
    expect(find.text('Campanhas'), findsOneWidget);
    expect(find.textContaining('Modo local'), findsOneWidget);

    // ===== Campanha =====
    await tester.tap(find.text('Campanhas'));
    await esperar();
    expect(find.text('Nenhuma campanha cadastrada.'), findsOneWidget);
    await tester.tap(find.byType(FloatingActionButton));
    await esperar();
    await tester.enterText(find.widgetWithText(TextFormField, 'Nome da campanha'), 'Ilha da Ganância');
    await tester.enterText(find.widgetWithText(TextFormField, 'Mestre'), 'Ana');
    await tester.tap(find.text('Salvar'));
    await esperar();
    expect(find.text('Ilha da Ganância'), findsOneWidget);
    expect(find.textContaining('0 personagem(ns)'), findsOneWidget);
    await tester.pageBack();
    await esperar();

    // ===== Personagem (formulário em etapas) =====
    await tester.tap(find.text('Personagens'));
    await esperar();
    await tester.tap(find.byType(FloatingActionButton));
    await esperar();
    await tester.enterText(find.widgetWithText(TextField, 'Nome'), 'Gon');
    // Escolhe a campanha
    await tester.tap(find.text('Sem campanha'));
    await esperar();
    await tester.tap(find.text('Ilha da Ganância').last);
    await esperar();
    await tester.tap(find.text('Próximo').hitTestable().first);
    await esperar();
    await tester.enterText(find.widgetWithText(TextField, 'Atributo 1'), '3');
    await tester.tap(find.text('Próximo').hitTestable().first);
    await esperar();
    await tester.tap(find.text('Próximo').hitTestable().first);
    await esperar();
    await tester.tap(find.text('Salvar').hitTestable().first);
    await esperar();
    expect(find.text('Gon'), findsOneWidget);

    // ===== Ficha e técnica =====
    await tester.tap(find.text('Gon'));
    await esperar();
    expect(find.text('Ilha da Ganância'), findsOneWidget); // campanha aparece na ficha
    await tester.tap(find.text('Técnicas'));
    await esperar();
    await tester.tap(find.text('Nova técnica'));
    await esperar();
    await tester.enterText(find.widgetWithText(TextFormField, 'Nome'), 'Jajanken');
    await tester.tap(find.text('Salvar'));
    await esperar();
    expect(find.text('Jajanken'), findsOneWidget);
    expect(find.textContaining('Grau 1 - Ruim'), findsOneWidget);
    await tester.tap(find.byTooltip('Evoluir grau'));
    await esperar();
    expect(find.textContaining('Grau 2 - Regular'), findsOneWidget);

    // ===== Inventário =====
    await tester.tap(find.text('Inventário'));
    await esperar();
    await esperar(); // a aba cria o ItemCubit só quando aparece
    await tester.tap(find.text('Adicionar item'));
    await esperar();
    await tester.enterText(find.widgetWithText(TextFormField, 'Nome'), 'Vara de pescar');
    await tester.tap(find.text('Salvar'));
    await esperar();
    expect(find.text('Vara de pescar'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add_circle_outline));
    await esperar();
    expect(find.text('2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() => db.close());
  });
}
