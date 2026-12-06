import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/project.dart';
import 'project_image_carousel.dart';

Future<void> showProjectDetailsSheet(
  BuildContext context, {
  required Project project,
  required int projectIndex,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.5),
    builder: (context) => ProjectDetailsSheet(
      project: project,
      projectIndex: projectIndex,
    ),
  );
}

class ProjectDetailsSheet extends StatelessWidget {
  final Project project;
  final int projectIndex;

  const ProjectDetailsSheet({
    super.key,
    required this.project,
    required this.projectIndex,
  });

  String get _formattedNumber => (projectIndex + 1).toString().padLeft(2, '0');

  Future<void> _openUrl(String urlString) async {
    final uri = Uri.parse(urlString);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final screenHeight = MediaQuery.of(context).size.height;

    return Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 820,
          maxHeight: screenHeight * 0.88,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.backgroundLight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(color: AppColors.glassBorder, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 32,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.glassBorder,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  isMobile ? 20 : 28,
                  16,
                  isMobile ? 16 : 24,
                  12,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryAccent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'PROJECT $_formattedNumber',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.primaryAccent,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                              letterSpacing: 0.8,
                            ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryAccent.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.secondaryAccent.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Text(
                          project.category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.secondaryAccent,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      tooltip: 'Close',
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.backgroundDark,
                        foregroundColor: AppColors.textPrimary,
                      ),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Divider(color: AppColors.glassBorder, height: 1),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(isMobile ? 20 : 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full Preview Image Carousel
                      if (project.galleryImages.isNotEmpty) ...[
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.glassBorder),
                          ),
                          child: ProjectImageCarousel(
                            images: project.galleryImages,
                            height: isMobile ? 220 : 300,
                            fit: BoxFit.contain,
                            borderRadius: BorderRadius.circular(17),
                            backgroundColor: AppColors.backgroundDark,
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Title & Role
                      Text(
                        project.title,
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              color: AppColors.textPrimary,
                              fontSize: isMobile ? 26 : 34,
                            ),
                      ),
                      if (project.role != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          project.role!,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.secondaryAccent,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                        ),
                      ],
                      if (project.client != null &&
                          project.client!.trim().isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          project.client!.trim(),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                        ),
                      ],
                      const SizedBox(height: 16),

                      // Overview
                      Text(
                        'Overview',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        project.detailedDescription ?? project.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.65,
                              fontSize: isMobile ? 14 : 16,
                            ),
                      ),

                      // Highlights
                      if (project.highlights.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Text(
                          'Key Highlights',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 12),
                        ...project.highlights.map(
                          (highlight) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 4),
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryAccent
                                        .withValues(alpha: 0.35),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check_rounded,
                                    size: 13,
                                    color: AppColors.secondaryAccent,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    highlight,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColors.textSecondary,
                                          fontSize: 14,
                                          height: 1.5,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],

                      // Tools Used
                      const SizedBox(height: 24),
                      Text(
                        'Tools & Technologies',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: project.tools.map((tool) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundDark,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.glassBorder),
                            ),
                            child: Text(
                              tool,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                            ),
                          );
                        }).toList(),
                      ),

                      // External Links (when present)
                      if (_hasAnyLinks) ...[
                        const SizedBox(height: 28),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            if (project.androidLink != null)
                              _buildLinkButton(
                                context,
                                icon: Icons.android_rounded,
                                label: 'Google Play',
                                url: project.androidLink!,
                              ),
                            if (project.iosLink != null)
                              _buildLinkButton(
                                context,
                                icon: Icons.apple_rounded,
                                label: 'App Store',
                                url: project.iosLink!,
                              ),
                            if (project.liveLink != null)
                              _buildLinkButton(
                                context,
                                icon: Icons.open_in_new_rounded,
                                label: 'Live Demo',
                                url: project.liveLink!,
                              ),
                            if (project.githubLink != null)
                              _buildLinkButton(
                                context,
                                icon: Icons.code_rounded,
                                label: 'Source Code',
                                url: project.githubLink!,
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool get _hasAnyLinks =>
      project.androidLink != null ||
      project.iosLink != null ||
      project.liveLink != null ||
      project.githubLink != null;

  Widget _buildLinkButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String url,
  }) {
    return ElevatedButton.icon(
      onPressed: () => _openUrl(url),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryAccent,
        foregroundColor: AppColors.backgroundLight,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      icon: Icon(icon, size: 18, color: AppColors.primaryAccent),
      label: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
