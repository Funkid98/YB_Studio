import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:youssef_portfolio/app.dart';
import 'package:youssef_portfolio/data/projects_data.dart';

void main() {
  testWidgets('Portfolio renders key sections and filters projects',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const YoussefPortfolioApp());
    await tester.pump();

    // Hero identity & CTA
    expect(find.textContaining('I MAKE'), findsOneWidget);
    expect(find.text('EXPLORE MY WORK'), findsOneWidget);

    // Projects exist and category labels render
    expect(portfolioProjects.isNotEmpty, isTrue);
    expect(find.text('ALPHAZ'), findsOneWidget);
    expect(find.text('COLOR GRADING STUDY'), findsWidgets);

    // Contact CTA & details render
    expect(find.textContaining('HAVE A PROJECT'), findsOneWidget);
    expect(find.text('CHAT ON WHATSAPP'), findsOneWidget);

    // Tapping a project card opens the dedicated Project Detail Screen
    await Scrollable.ensureVisible(
      tester.element(find.text('ALPHAZ')),
      alignment: 0.5,
    );
    await tester.pump();
    await tester.tap(find.text('ALPHAZ'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('BACK TO WORK'), findsOneWidget);
    expect(find.text('EDITING APPROACH'), findsOneWidget);
  });
}
