import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_grid.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_list.dart';

void main() {
  testWidgets('Compact (< 600): menampilkan NavigationBar dan MenuList',
      (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(MenuList), findsOneWidget);
    expect(find.byType(MenuGrid), findsNothing);
  });

  testWidgets(
      'Expanded (>= 840): menampilkan NavigationRail, MenuGrid, dan MenuDetail',
      (tester) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(MenuGrid), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
  });

  testWidgets('Tidak ada overflow pada teks 200% dan orientasi landscape',
      (tester) async {
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });

    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
