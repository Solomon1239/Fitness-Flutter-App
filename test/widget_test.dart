import 'package:flutter_test/flutter_test.dart';
import 'package:ads_app_fitness_model/main.dart';

void main() {
  testWidgets('First test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
  });
}
