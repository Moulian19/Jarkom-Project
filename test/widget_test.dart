import 'package:flutter_test/flutter_test.dart';
import 'package:toko_kue/main.dart';

void main() {
  testWidgets('Rona Kue app test', (WidgetTester tester) async {
    await tester.pumpWidget(const RonaKueApp());
  });
}