import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/project.dart';

class ProjectShowcaseCard extends StatefulWidget {
  final Project project;
  final int projectIndex;
  final VoidCallback onOpenDetails;

  const ProjectShowcaseCard({
    super.key,
    required this.project,
    required this.projectIndex,
    required this.onOpenDetails,
  });

  @override
  State<ProjectShowcaseCard> createState() => _ProjectShowcaseCardState();
}

class _ProjectShowcaseCardState extends State<ProjectShowcaseCard> {
  bool _isImageHovered = false;
  bool _isDetailsButtonHovered = false;

  String get _formattedNumber => (widget.projectIndex + 1).toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundLight.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.glassBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.02, 0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: Column(
          key: ValueKey('${widget.project.title}_${widget.projectIndex}'),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildImageBanner(context, isMobile),
            _buildContentBody(context, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildImageBanner(BuildContext context, bool isMobile) {
    final bannerHeight = isMobile ? 320.0 : 440.0;
    final String? primaryImage = widget.project.imageUrl ??
        (widget.project.galleryImages.isNotEmpty
            ? widget.project.galleryImages.first
            : null);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isImageHovered = true),
      onExit: (_) => setState(() => _isImageHovered = false),
      child: GestureDetector(
        onTap: widget.onOpenDetails,
        child: SizedBox(
          height: bannerHeight,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Project Image
              AnimatedScale(
                scale: _isImageHovered ? 1.03 : 1.0,
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                child: primaryImage != null
                    ? Image.asset(
                        primaryImage,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        color: AppColors.backgroundDark,
                        child: const Center(
                          child: Icon(
                            Icons.apps_rounded,
                            size: 56,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
              ),

              // Subtle top & bottom gradient scrim for pill readability
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.45),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.55),
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),

              // Top badges row
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildFrostedBadge(
                      context,
                      text: 'PROJECT $_formattedNumber',
                      textColor: AppColors.primaryAccent,
                      borderColor:
                          AppColors.primaryAccent.withValues(alpha: 0.45),
                    ),
                    // MouseRegion(
                    //   cursor: SystemMouseCursors.click,
                    //   child: GestureDetector(
                    //     onTap: widget.onOpenDetails,
                    //     child: _buildFrostedBadge(
                    //       context,
                    //       icon: Icons.visibility_outlined,
                    //       text: 'Click for Details',
                    //       textColor: AppColors.backgroundLight,
                    //       borderColor: Colors.white.withValues(alpha: 0.25),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),

              // Bottom highlight chips
              if (widget.project.highlights.isNotEmpty)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.project.highlights
                        .map(
                          (highlight) => _buildFrostedBadge(
                            context,
                            text: highlight,
                            textColor: AppColors.backgroundLight,
                            borderColor:
                                AppColors.primaryAccent.withValues(alpha: 0.35),
                          ),
                        )
                        .toList(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFrostedBadge(
    BuildContext context, {
    IconData? icon,
    required String text,
    required Color textColor,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.62),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: AppColors.primaryAccent),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: textColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentBody(BuildContext context, bool isMobile) {
    final String? client = widget.project.client?.trim();
    final bool hasClient = client != null && client.isNotEmpty;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 20.0 : 28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title & Role/Category Row
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 8,
            spacing: 12,
            children: [
              SizedBox(
                width: isMobile ? double.infinity : null,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        widget.project.title,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: AppColors.secondaryAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: isMobile ? 22 : 28,
                            ),
                      ),
                    ),
                    if (!isMobile) ...[
                      const SizedBox(width: 16),
                      Text(
                        widget.project.role ?? widget.project.category,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isMobile)
                Text(
                  widget.project.role ?? widget.project.category,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                ),
            ],
          ),
          if (hasClient) ...[
            const SizedBox(height: 6),
            Text(
              client,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: isMobile ? 13 : 14,
                  ),
            ),
          ],
          const SizedBox(height: 10),

          // Description
          Text(
            widget.project.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: isMobile ? 14 : 16,
                  height: 1.55,
                ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Divider(
              color: AppColors.glassBorder,
              height: 1,
              thickness: 1,
            ),
          ),

          // Tools Used & Project Details Button
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildToolsWrap(context),
                const SizedBox(height: 18),
                Align(
                  alignment: Alignment.centerLeft,
                  child: _buildDetailsButton(context),
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: _buildToolsWrap(context)),
                const SizedBox(width: 16),
                _buildDetailsButton(context),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildToolsWrap(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: widget.project.tools.map((tool) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.backgroundDark,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: Text(
            tool,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDetailsButton(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isDetailsButtonHovered = true),
      onExit: (_) => setState(() => _isDetailsButtonHovered = false),
      child: GestureDetector(
        onTap: widget.onOpenDetails,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color:
                _isDetailsButtonHovered ? AppColors.secondaryAccent : AppColors.primaryAccent.withValues(alpha: 0.22),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isDetailsButtonHovered
                  ? AppColors.secondaryAccent
                  : AppColors.secondaryAccent.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Project Details',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _isDetailsButtonHovered ? AppColors.backgroundLight : AppColors.secondaryAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.north_east_rounded,
                size: 16,
                color: _isDetailsButtonHovered ? AppColors.primaryAccent : AppColors.secondaryAccent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
