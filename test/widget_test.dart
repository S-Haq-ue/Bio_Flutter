import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:haq_wt_u_nd_2_know/core/providers/home_provider.dart';
import 'package:haq_wt_u_nd_2_know/presentation/sections/about_section.dart';
import 'package:haq_wt_u_nd_2_know/presentation/sections/projects_section.dart';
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

    expect(find.text('PROJECT INDEX (3)'), findsOneWidget);
    expect(find.text('PROJECT 01'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.text('Hipay Payment Solutions'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.text('1/3'),
      ),
      findsOneWidget,
    );

    // Swipe carousel in showcase card to second slide.
    await tester.fling(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.byType(PageView),
      ),
      const Offset(-500, 0),
      1000,
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.text('2/3'),
      ),
      findsOneWidget,
    );

    // Select second project from the left index list.
    await tester.tap(find.text('I Gold').first);
    await tester.pumpAndSettle();

    expect(find.text('PROJECT 02'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProjectShowcaseCard),
        matching: find.text('I Gold'),
      ),
      findsOneWidget,
    );

    // Open the project details sheet via the Project Details button.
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

    // Swipe carousel in details sheet to second slide.
    await tester.fling(
      find.descendant(
        of: find.byType(ProjectDetailsSheet),
        matching: find.byType(PageView),
      ),
      const Offset(-500, 0),
      1000,
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(ProjectDetailsSheet),
        matching: find.text('2/3'),
      ),
      findsOneWidget,
    );
  });
}
