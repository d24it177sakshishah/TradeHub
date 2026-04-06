import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tradehub/app.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TradeHubApp());
    expect(find.byType(MaterialApp), findsWidgets);
  });
}
