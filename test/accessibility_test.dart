
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'Accessibility guidelines pada tombol dan teks',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('SIAP-GENERUS'),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: null,
                    child: Text('Login'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      final handle = tester.ensureSemantics();
      await tester.pumpAndSettle();

      await expectLater(
        tester,
        meetsGuideline(androidTapTargetGuideline),
      );

      await expectLater(
        tester,
        meetsGuideline(labeledTapTargetGuideline),
      );

      await expectLater(
        tester,
        meetsGuideline(textContrastGuideline),
      );

      handle.dispose();
    },
  );
}
