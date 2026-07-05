import 'package:chef_ai/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ChefAiApp renders', (WidgetTester tester) async {
    await tester.pumpWidget(const ChefAiApp());
    expect(find.byType(ChefAiApp), findsOneWidget);
  });
}
