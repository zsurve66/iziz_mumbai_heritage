import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mumbai_heritage_walk/presentation/app.dart';
import 'package:mumbai_heritage_walk/presentation/providers/search_provider.dart';
import 'package:mumbai_heritage_walk/presentation/providers/tour_provider.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Search TextField appears and accepts input',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SearchProvider()),
          ChangeNotifierProvider(create: (_) => TourProvider()),
        ],
        child: const MyApp(),
      ),
    );

    // Verify that search input field is present
    final searchField = find.byType(TextField);
    expect(searchField, findsOneWidget);

    // Enter text into the TextField
    await tester.enterText(searchField, 'Mumbai');
    await tester.pump();

    // Verify entered text
    TextField textFieldWidget = tester.widget(searchField);
    expect(textFieldWidget.controller?.text ?? '', 'Mumbai');
  });
}
