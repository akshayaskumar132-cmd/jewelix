import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_jewelix_/main.dart';

void main() {
  testWidgets('BottomNavigationBar switches between connected screens',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Initial tab: Dashboard
    expect(find.text('Home Dashboard'), findsOneWidget);
    expect(find.text('Identify & Catalog Piece'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Tap Scan tab
    await tester.tap(find.text('Scan'));
    await tester.pumpAndSettle();
    expect(find.text('Scan & Identify'), findsOneWidget);
    expect(find.text('Scan with Macro Camera'), findsOneWidget);

    // Tap Low Stock tab
    await tester.tap(find.text('Low Stock'));
    await tester.pumpAndSettle();
    expect(find.text('Low Stock Overview'), findsWidgets);
    expect(find.text('18k Hinged Bangles'), findsOneWidget);

    // Tap Recent tab
    await tester.tap(find.text('Recent'));
    await tester.pumpAndSettle();
    expect(find.text('Recently Added Jewellery'), findsOneWidget);
    expect(find.text('Recently Added'), findsOneWidget);

    // Tap back to Dashboard tab
    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('Home Dashboard'), findsOneWidget);
  });
}
