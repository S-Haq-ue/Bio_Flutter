import 'package:flutter/material.dart';
import 'package:haq_wt_u_nd_2_know/presentation/widgets/project_details_sheet.dart';
import 'package:haq_wt_u_nd_2_know/presentation/widgets/project_showcase_card.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/project.dart';

class ProjectIndexList extends StatelessWidget {
  final List<Project> projects;
  final int selectedIndex;
  final int? hoveredIndex;
  final ValueChanged<int> onSelect;
  final ValueChanged<int?> onHover;
  final bool isHorizontal;
  final double indexWidth;
  final Project projectSelected;

  const ProjectIndexList({
    super.key,
    required this.projects,
    required this.selectedIndex,
    required this.hoveredIndex,
    required this.onSelect,
    required this.onHover,
    this.isHorizontal = false,
    this.indexWidth = 340,
    required this.projectSelected,
  });

  String _formatIndex(int index) => (index + 1).toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    if (isHorizontal) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(context),
          const SizedBox(height: 12),
          SizedBox(
            height: 78,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: projects.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) => SizedBox(
                width: 230,
                child: _buildIndexItem(context, projects[index], index),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildShowcaseCard(context),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHeader(context),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: indexWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: List.generate(projects.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: index == projects.length - 1 ? 0 : 12),
                    child: _buildIndexItem(context, projects[index], index),
                  );
                }),
              ),
            ),
            const SizedBox(width: 28),
            Expanded(
              child: _buildShowcaseCard(context),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildShowcaseCard(BuildContext context) {
    return ProjectShowcaseCard(
      project: projectSelected,
      projectIndex: selectedIndex,
      onOpenDetails: () => showProjectDetailsSheet(
        context,
        project: projectSelected,
        projectIndex: selectedIndex,
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Text(
      'PROJECT INDEX (${projects.length})',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.6,
          ),
    );
  }

  Widget _buildIndexItem(BuildContext context, Project project, int index) {
    final isSelected = index == selectedIndex;
    final isHovered = index == hoveredIndex;

    final Color backgroundColor = isSelected
        ? AppColors.secondaryAccent
        : isHovered
            ? AppColors.backgroundLight.withValues(alpha: 0.9)
            : AppColors.backgroundLight.withValues(alpha: 0.5);

    final Color borderColor = isSelected
        ? AppColors.secondaryAccent
        : isHovered
            ? AppColors.primaryAccent
            : AppColors.glassBorder;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => onHover(index),
      onExit: (_) => onHover(null),
      child: GestureDetector(
        onTap: () => onSelect(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1.2),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.secondaryAccent.withValues(alpha: 0.2),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Row(
            children: [
              Text(
                _formatIndex(index),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected ? AppColors.primaryAccent : AppColors.textSecondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      letterSpacing: 1.0,
                    ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            project.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: isSelected ? AppColors.backgroundLight : AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                isSelected ? AppColors.primaryAccent : AppColors.secondaryAccent.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      project.category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isSelected
                                ? AppColors.backgroundLight.withValues(alpha: 0.78)
                                : AppColors.textSecondary,
                            fontSize: 12,
                          ),
                    ),
                  ],
                ),
              ),
              if (isSelected) ...[
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.backgroundLight,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
