import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_nada_resturant_menu/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NadaRestaurantApp());
    expect(find.byType(NadaRestaurantApp), findsOneWidget);
  });
}
