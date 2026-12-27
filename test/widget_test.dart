import 'package:flutter_test/flutter_test.dart';
import 'package:bumdes_desktop/main.dart';

void main() {
  testWidgets('BumdesDesktopApp smoke test', (WidgetTester tester) async {
    expect(const BumdesDesktopApp(), isA<BumdesDesktopApp>());
  });
}
