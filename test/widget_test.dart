import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:devgame_portfolio/game_details_page.dart';
import 'package:devgame_portfolio/main.dart';
import 'package:devgame_portfolio/portfolio_data.dart';

void main() {
  testWidgets('Portfolio renders key sections', (WidgetTester tester) async {
    await tester.pumpWidget(const DevGamePortfolioApp());
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('WELCOME!'), findsOneWidget);
    expect(find.text('HELLO!\nI AM NHAN'), findsOneWidget);
    expect(find.text('VIEW PROJECTS'), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
  });

  testWidgets('Game details page renders selected project', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: GameDetailsPage(
          game: PortfolioContent.games.first,
          onOpenLink: (_) async {},
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('PROJECT DETAILS'), findsOneWidget);
    expect(find.textContaining('Little Valley'), findsWidgets);
    expect(find.text('PROJECT FACTS'), findsOneWidget);
  });
}
