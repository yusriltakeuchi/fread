import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fread/presentation/widgets/common/fread_badge.dart';

void main() {
  testWidgets('badge renders its label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: FreadBadge(label: 'VERIFIED')),
      ),
    );

    expect(find.text('VERIFIED'), findsOneWidget);
  });
}
