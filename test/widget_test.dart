import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:haq_wt_u_nd_2_know/core/providers/home_provider.dart';
import 'package:haq_wt_u_nd_2_know/presentation/sections/about_section.dart';
import 'package:haq_wt_u_nd_2_know/presentation/sections/experience_section.dart';
import 'package:haq_wt_u_nd_2_know/presentation/sections/hero_section.dart';
import 'package:haq_wt_u_nd_2_know/presentation/sections/projects_section.dart';
import 'package:haq_wt_u_nd_2_know/presentation/widgets/datas.dart';
import 'package:haq_wt_u_nd_2_know/presentation/widgets/project_details_sheet.dart';
import 'package:haq_wt_u_nd_2_know/presentation/widgets/project_image_carousel.dart';
import 'package:haq_wt_u_nd_2_know/presentation/widgets/project_showcase_card.dart';

class _TestHomeProvider extends HomeProvider {
  final List<String> navigatedSections = [];

  @override
  void scrollToSection(String section) {
    navigatedSections.add(section);
  }
}

void main() {
  testWidgets('HeroSection reveals greeting animation on mouse hover', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: HeroSection(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text("Hi, I'm "), findsOneWidget);
    expect(find.text('Haq'), findsOneWidget);
    expect(find.text('A Software Engineer.'), findsOneWidget);
    expect(
      find.text('Building beautiful, high-performance apps across all platforms.'),
      findsOneWidget,
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);

    // Move mouse over the centered hero text block.
    await gesture.moveTo(tester.getCenter(find.text('A Software Engineer.')));
    await tester.pumpAndSettle();

    final pillOpacity = tester.widget<Opacity>(
      find.ancestor(
        of: find.text('Nice to meet you'),
        matching: find.byType(Opacity),
      ).first,
    );
    expect(pillOpacity.opacity, 1.0);

    final handOpacity = tester.widget<Opacity>(
      find.ancestor(
        of: find.byIcon(Icons.waving_hand_rounded),
        matching: find.byType(Opacity),
      ).first,
    );
    expect(handOpacity.opacity, 1.0);

    // Move mouse away from the centered hero text block.
    await gesture.moveTo(const Offset(10, 10));
    await tester.pumpAndSettle();

    final pillOpacityAfterExit = tester.widget<Opacity>(
      find.ancestor(
        of: find.text('Nice to meet you'),
        matching: find.byType(Opacity),
      ).first,
    );
    expect(pillOpacityAfterExit.opacity, 0.0);
  });

  testWidgets('AboutSection CTA buttons navigate to Projects and Contact', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final homeProvider = _TestHomeProvider();

    await tester.pumpWidget(
      ChangeNotifierProvider<HomeProvider>.value(
        value: homeProvider,
        child: const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: AboutSection(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Explore My Work'), findsOneWidget);
    expect(find.text("Let's Connect"), findsOneWidget);

    await tester.ensureVisible(find.text('Explore My Work'));
    await tester.tap(find.text('Explore My Work'));
    await tester.pump();
    await tester.ensureVisible(find.text("Let's Connect"));
    await tester.tap(find.text("Let's Connect"));
    await tester.pump();

    expect(homeProvider.navigatedSections, ['Projects', 'Contact']);
  });

  testWidgets('ProjectsSection switches projects and opens details sheet', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ProjectsSection(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PROJECT INDEX (${projects.length})'), findsOneWidget);
    expect(find.text('PROJECT 01'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.text(projects.first.title),
      ),
      findsOneWidget,
    );
    for (final highlight in projects.first.highlights) {
      expect(
        find.descendant(
          of: find.byType(ProjectShowcaseCard),
          matching: find.text(highlight),
        ),
        findsOneWidget,
      );
    }
    expect(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.byType(ProjectImageCarousel),
      ),
      findsNothing,
    );
    expect(
      tester
          .getSize(
            find.descendant(
              of: find.byType(ProjectShowcaseCard),
              matching: find.byType(SizedBox),
            ).first,
          )
          .height,
      440.0,
    );

    // Select second project from the left index list.
    await tester.tap(find.text(projects[1].title).first);
    await tester.pumpAndSettle();

    expect(find.text('PROJECT 02'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.text(projects[1].title),
      ),
      findsOneWidget,
    );

    // Open the project details sheet via the Project Details button.
    await tester.ensureVisible(find.text('Project Details'));
    await tester.tap(find.text('Project Details'));
    await tester.pumpAndSettle();

    expect(find.byType(ProjectDetailsSheet), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Tools & Technologies'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProjectDetailsSheet),
        matching: find.byType(ProjectImageCarousel),
      ),
      findsOneWidget,
    );
  });

  testWidgets('ProjectsSection renders cleanly on mobile without duplicate cards', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ProjectsSection(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ProjectShowcaseCard), findsOneWidget);
    expect(find.text('PROJECT 01'), findsOneWidget);
  });

  testWidgets('ExperienceSection renders experience entries from datas.dart', (
    WidgetTester tester,
  ) async {
    for (final viewportSize in const [Size(1400, 1000), Size(390, 844)]) {
      tester.view.physicalSize = viewportSize;
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ExperienceSection(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      for (final experience in experiences) {
        expect(find.text(experience.role), findsOneWidget);
        expect(find.text(experience.companyWithLocation), findsOneWidget);
        expect(find.text(experience.duration), findsOneWidget);
        for (final highlight in experience.highlights) {
          expect(find.text(highlight), findsOneWidget);
        }
      }
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
