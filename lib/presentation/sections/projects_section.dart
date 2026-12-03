import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/projects_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/project.dart';
import '../widgets/project_details_sheet.dart';
import '../widgets/project_index_list.dart';
import '../widgets/project_showcase_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const List<Project> _projects = [
    Project(
      title: 'Hipay Payment Solutions',
      category: 'Recharge Application',
      role: 'Flutter Developer',
      description: 'A recharge application for Indian and international mobile, D2H, and card recharge.',
      detailedDescription:
          'A cross-platform recharge and payment solution built with Flutter, supporting domestic and international mobile top-ups, D2H recharges, and card recharge workflows with real-time notifications.',
      tools: ['Flutter', 'Dart', 'Provider', 'FCM', 'REST API'],
      highlights: [
        'Mobile & D2H Recharge',
        'International Top-up',
        'FCM Notifications',
      ],
      imageUrl: 'assets/images/public_service.jpeg',
      images: [
        'assets/images/public_service.jpeg',
        'assets/images/hipay.jpeg',
        'assets/images/public_service.jpeg',
      ],
      androidLink: 'https://play.google.com/store/apps/details?id=ae.hipay',
      iosLink: 'https://apps.apple.com/in/app/hipay-payment-services/id6498886922',
    ),
    Project(
      title: 'I Gold',
      category: 'Finance Application',
      role: 'Flutter Developer',
      description: 'An application providing real-time currency, bullion, and commodity rates.',
      detailedDescription:
          'A live bullion and financial rates tracking application built with Flutter and Provider, delivering up-to-date currency exchange, gold/bullion pricing, and commodity market figures.',
      tools: ['Flutter', 'Dart', 'Provider', 'REST API'],
      highlights: [
        'Live Bullion Rates',
        'Currency Tracking',
        'Commodity Updates',
      ],
      imageUrl: 'assets/images/igold.jpeg',
      images: [
        'assets/images/igold.jpeg',
        'assets/images/igold.jpeg',
        'assets/images/igold.jpeg',
      ],
    ),
    Project(
      title: 'Pay In Pay',
      category: 'Recharge Application',
      role: 'Flutter Developer',
      description: 'A recharge application for Indian and international mobile, D2H, and card recharge.',
      detailedDescription:
          'A fast, reliable Flutter recharge application for Indian and international mobile, D2H, and prepaid card transactions with push alerts and clean state management.',
      tools: ['Flutter', 'Dart', 'Provider', 'FCM', 'REST API'],
      highlights: [
        'Multi-Operator Recharge',
        'D2H & Card Services',
        'Push Alerts',
      ],
      imageUrl: 'assets/images/payinpay.jpeg',
      images: [
        'assets/images/payinpay.jpeg',
        'assets/images/payinpay.jpeg',
        'assets/images/payinpay.jpeg',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    return ChangeNotifierProvider(
      create: (_) => ProjectsProvider(projects: _projects),
      child: Consumer<ProjectsProvider>(
        builder: (context, provider, _) {
          final filtered = provider.filteredProjects;
          final selectedProject = provider.selectedProject;
          final selectedIndex = provider.safeSelectedIndex;

          return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: 80,
              horizontal: isMobile ? 24 : 48,
            ),
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context, provider, isMobile),
                  SizedBox(height: isMobile ? 32 : 48),
                  if (filtered.isEmpty || selectedProject == null)
                    _buildEmptyState(context)
                  else if (provider.isGridView)
                    _buildGridView(context, filtered, isMobile)
                  else if (isMobile)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ProjectIndexList(
                          projects: filtered,
                          selectedIndex: selectedIndex,
                          hoveredIndex: provider.hoveredIndex,
                          onSelect: provider.selectProject,
                          onHover: provider.setHoveredIndex,
                          isHorizontal: true,
                        ),
                        const SizedBox(height: 20),
                        ProjectShowcaseCard(
                          project: selectedProject,
                          projectIndex: selectedIndex,
                          onOpenDetails: () => showProjectDetailsSheet(
                            context,
                            project: selectedProject,
                            projectIndex: selectedIndex,
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: isTablet ? 270 : 340,
                          child: ProjectIndexList(
                            projects: filtered,
                            selectedIndex: selectedIndex,
                            hoveredIndex: provider.hoveredIndex,
                            onSelect: provider.selectProject,
                            onHover: provider.setHoveredIndex,
                          ),
                        ),
                        const SizedBox(width: 28),
                        Expanded(
                          child: ProjectShowcaseCard(
                            project: selectedProject,
                            projectIndex: selectedIndex,
                            onOpenDetails: () => showProjectDetailsSheet(
                              context,
                              project: selectedProject,
                              projectIndex: selectedIndex,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ProjectsProvider provider,
    bool isMobile,
  ) {
    final titleBlock = Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            Text(
              'My ',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: AppColors.textPrimary.withValues(alpha: 0.5),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
            Text(
              'Projects',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.primaryAccent,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: AppColors.primaryAccent.withValues(alpha: 0.5),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Selected work across mobile recharge platforms and real-time finance apps.',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                fontSize: isMobile ? 14 : 16,
              ),
        ),
      ],
    );

    // final controlsBlock = Wrap(
    //   spacing: 12,
    //   runSpacing: 12,
    //   alignment: isMobile ? WrapAlignment.center : WrapAlignment.end,
    //   crossAxisAlignment: WrapCrossAlignment.center,
    //   children: [
    //     // Category filter pills
    //     Container(
    //       padding: const EdgeInsets.all(4),
    //       decoration: BoxDecoration(
    //         color: AppColors.backgroundLight.withValues(alpha: 0.6),
    //         borderRadius: BorderRadius.circular(14),
    //         border: Border.all(color: AppColors.glassBorder),
    //       ),
    //       child: Wrap(
    //         spacing: 4,
    //         runSpacing: 4,
    //         children: provider.categories.map((category) {
    //           final isSelected = provider.selectedCategory == category;
    //           return MouseRegion(
    //             cursor: SystemMouseCursors.click,
    //             child: GestureDetector(
    //               onTap: () => provider.selectCategory(category),
    //               child: AnimatedContainer(
    //                 duration: const Duration(milliseconds: 200),
    //                 padding: const EdgeInsets.symmetric(
    //                   horizontal: 14,
    //                   vertical: 8,
    //                 ),
    //                 decoration: BoxDecoration(
    //                   color: isSelected
    //                       ? AppColors.secondaryAccent
    //                       : Colors.transparent,
    //                   borderRadius: BorderRadius.circular(10),
    //                 ),
    //                 child: Text(
    //                   category,
    //                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
    //                         color: isSelected
    //                             ? AppColors.backgroundLight
    //                             : AppColors.textSecondary,
    //                         fontWeight:
    //                             isSelected ? FontWeight.w700 : FontWeight.w500,
    //                         fontSize: 12,
    //                       ),
    //                 ),
    //               ),
    //             ),
    //           );
    //         }).toList(),
    //       ),
    //     ),

    //     // Showcase / Grid View Switcher
    //     Container(
    //       padding: const EdgeInsets.all(4),
    //       decoration: BoxDecoration(
    //         color: AppColors.backgroundLight.withValues(alpha: 0.6),
    //         borderRadius: BorderRadius.circular(14),
    //         border: Border.all(color: AppColors.glassBorder),
    //       ),
    //       child: Row(
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //           _buildViewModeButton(
    //             context,
    //             icon: Icons.view_sidebar_outlined,
    //             tooltip: 'Interactive Showcase',
    //             isSelected: !provider.isGridView,
    //             onTap: () => provider.setGridView(false),
    //           ),
    //           const SizedBox(width: 4),
    //           _buildViewModeButton(
    //             context,
    //             icon: Icons.grid_view_rounded,
    //             tooltip: 'Grid View',
    //             isSelected: provider.isGridView,
    //             onTap: () => provider.setGridView(true),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ],
    // );

    // if (isMobile) {
    //   return Column(
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     children: [
    //       titleBlock,
    //       const SizedBox(height: 24),
    //       controlsBlock,
    //     ],
    //   );
    // }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: titleBlock),
        const SizedBox(width: 24),
        // controlsBlock,
      ],
    );
  }

  Widget _buildViewModeButton(
    BuildContext context, {
    required IconData icon,
    required String tooltip,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.secondaryAccent : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 18,
              color: isSelected ? AppColors.primaryAccent : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGridView(
    BuildContext context,
    List<Project> projects,
    bool isMobile,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double maxWidth = constraints.maxWidth;
        final int columns = isMobile || maxWidth < 720 ? 1 : 2;
        const double spacing = 24;
        final double itemWidth = (maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: List.generate(projects.length, (index) {
            final project = projects[index];
            return SizedBox(
              width: itemWidth,
              child: ProjectShowcaseCard(
                project: project,
                projectIndex: index,
                onOpenDetails: () => showProjectDetailsSheet(
                  context,
                  project: project,
                  projectIndex: index,
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.folder_open_rounded,
            size: 40,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 12),
          Text(
            'No projects in this category yet.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}
