import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:aprova_plus/main.dart';
import 'package:aprova_plus/providers/app_provider.dart';

void main() {
  testWidgets('App loads splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppProvider(),
        child: const AprovaPlusApp(),
      ),
    );

    expect(find.text('Aprova+'), findsOneWidget);
  });
}
