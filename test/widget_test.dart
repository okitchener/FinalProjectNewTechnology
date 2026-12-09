import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movie_rating_app/main.dart';

void main() {
  testWidgets('Movie Rating App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MovieRatingApp());

    // Verify app title is displayed
    expect(find.text('🎬 Movie Ratings'), findsOneWidget);

    // Verify navigation bar is present
    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    // Verify initial screen shows Discover tab
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
  });

  testWidgets('Navigation between tabs works', (WidgetTester tester) async {
    await tester.pumpWidget(const MovieRatingApp());

    // Tap on Favorites tab
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pumpAndSettle();

    // Verify we're on favorites screen
    expect(find.text('No Favorites Yet'), findsOneWidget);
  });
}
