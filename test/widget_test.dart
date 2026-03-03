import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mini_news_reader/main.dart';
import 'package:mini_news_reader/providers/post_provider.dart';

void main() {
  testWidgets('App renders HomeScreen with correct title', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => PostProvider()),
        ],
        child: const MiniNewsApp(),
      ),
    );

    // Verify appbar title
    expect(find.text('Mini News Reader'), findsOneWidget);
  });
}
