import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_web/models/project_model.dart';
import 'package:practice_web/view_models/projects_view_model.dart';
import 'package:practice_web/views/projects/project_card.dart';
import 'package:practice_web/views/projects/project_filter_controller.dart';
import 'package:practice_web/views/projects_view.dart';

Widget _buildTestHarness({
  Size viewportSize = const Size(1440, 900),
  bool disableAnimations = false,
}) {
  return MediaQuery(
    data: MediaQueryData(
      size: viewportSize,
      disableAnimations: disableAnimations,
    ),
    child: MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: ProjectsView(animateRow1: true),
        ),
      ),
    ),
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Initial load shows 6 featured projects and See More button',
      (tester) async {
    await tester.pumpWidget(_buildTestHarness());
    await tester.pumpAndSettle();

    expect(find.byType(ProjectCard), findsNWidgets(6));
    expect(find.text('Mmall'), findsOneWidget);
    expect(find.text('KhaoPiyo Restaurant Partner'), findsOneWidget);
    expect(find.text('ChatNova AI'), findsOneWidget);
    expect(find.text('Blood Donation'), findsOneWidget);
    expect(find.text('StyleHub Fashion Store'), findsOneWidget);
    expect(find.text('Van Tracking App'), findsOneWidget);
    expect(find.text('See More (6)'), findsOneWidget);
    expect(find.text('Quiz App'), findsNothing);

    // Every card and thumbnail in desktop 3-col rows must have identical width & height
    final cardRects = tester
        .widgetList<ProjectCard>(find.byType(ProjectCard))
        .map((w) => tester.getRect(find.byWidget(w)))
        .toList();
    for (final rect in cardRects) {
      expect(rect.width, closeTo(cardRects.first.width, 0.01));
    }
    final imageRects = tester
        .widgetList<Image>(find.byType(Image))
        .map((w) => tester.getRect(find.byWidget(w)))
        .toList();
    for (final rect in imageRects) {
      expect(rect.width, closeTo(imageRects.first.width, 0.01));
      expect(rect.height, closeTo(imageRects.first.height, 0.01));
    }
  });

  testWidgets('See More reveals remaining projects and toggles to Show Less',
      (tester) async {
    await tester.pumpWidget(_buildTestHarness());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('See More (6)'));
    await tester.tap(find.text('See More (6)'));
    await tester.pumpAndSettle();

    expect(find.byType(ProjectCard), findsNWidgets(12));
    expect(find.text('Quiz App'), findsOneWidget);
    expect(find.text('ChatNova AI'), findsOneWidget);
    expect(find.text('StyleHub Fashion Store'), findsOneWidget);
    expect(find.text('Show Less'), findsOneWidget);

    await tester.ensureVisible(find.text('Show Less'));
    await tester.tap(find.text('Show Less'));
    await tester.pumpAndSettle();

    expect(find.byType(ProjectCard), findsNWidgets(6));
    expect(find.text('See More (6)'), findsOneWidget);
  });

  testWidgets('Filter tabs switch categories, reset See More, and handle empty',
      (tester) async {
    await tester.pumpWidget(_buildTestHarness());
    await tester.pumpAndSettle();

    // Expand first
    await tester.ensureVisible(find.text('See More (6)'));
    await tester.tap(find.text('See More (6)'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNWidgets(12));

    // Switch to Apps -> resets back to 6
    await tester.ensureVisible(find.text('Apps'));
    await tester.tap(find.text('Apps'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNWidgets(6));
    expect(find.text('See More (4)'), findsOneWidget);

    // Switch to Websites -> shows 2 website projects
    await tester.tap(find.text('Websites'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNWidgets(2));
    expect(find.text('ChatNova AI'), findsOneWidget);
    expect(find.text('StyleHub Fashion Store'), findsOneWidget);

    // Switch to SaaS -> empty state
    await tester.tap(find.text('SaaS'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNothing);
    expect(find.text('No projects in this category yet.'), findsOneWidget);
  });

  testWidgets('Keyboard navigation moves across filter tabs', (tester) async {
    await tester.pumpWidget(_buildTestHarness());
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNWidgets(6));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNWidgets(2));
    expect(find.text('ChatNova AI'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.text('No projects in this category yet.'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    await tester.pumpAndSettle();
    expect(find.byType(ProjectCard), findsNWidgets(6));
  });

  testWidgets(
      'Responsive across 375px, 768px, 1024px, 1440px and reduced motion',
      (tester) async {
    for (final width in [375.0, 768.0, 1024.0, 1440.0]) {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        _buildTestHarness(
          viewportSize: Size(width, 900),
          disableAnimations: width == 375.0,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ProjectCard), findsNWidgets(6));
      expect(tester.takeException(), isNull);
    }
    tester.view.resetPhysicalSize();
  });

  test('ProjectFilterController handles category counts and filtering', () {
    final controller = ProjectFilterController(
      projects: const ProjectsViewModel().projects,
      initialFilter: ProjectFilter.all,
    );

    expect(controller.totalInFilter, 12);
    expect(controller.visible.length, 6);
    expect(
      controller.visible.map((p) => p.id).toList(),
      [
        'mmall',
        'khaopiyo-partner',
        'chatnova-web',
        'blood-donation',
        'stylehub-web',
        'van-tracking',
      ],
    );
    expect(controller.hasMore, isTrue);
    expect(controller.countFor(ProjectFilter.app), 10);
    expect(controller.countFor(ProjectFilter.website), 2);
    expect(controller.countFor(ProjectFilter.saas), 0);
  });
}
