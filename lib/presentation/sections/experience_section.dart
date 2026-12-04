import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/experience.dart';
import '../widgets/datas.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24.0 : 48.0,
        vertical: 100.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              Text(
                "Work ",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: AppColors.textPrimary.withValues(alpha: 0.5),
                      blurRadius: 10,
                    )
                  ],
                ),
              ),
              Text(
                "Experience",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: AppColors.primaryAccent,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: AppColors.primaryAccent.withValues(alpha: 0.5),
                      blurRadius: 10,
                    )
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 64),

          // Timeline
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Column(
              children: List.generate(
                experiences.length,
                (index) => _buildExperienceRow(
                  context: context,
                  isMobile: isMobile,
                  experience: experiences[index],
                  isFirst: index == 0,
                  isLast: index == experiences.length - 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceRow({
    required BuildContext context,
    required bool isMobile,
    required Experience experience,
    required bool isFirst,
    required bool isLast,
  }) {
    if (isMobile) {
      // Mobile Layout: Timeline drawn behind/beside content using Stack to avoid IntrinsicHeight overflows
      return Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 50,
            child: CustomPaint(
              painter: TimelinePainter(
                isActive: experience.isCurrent,
                isFirst: isFirst,
                isLast: isLast,
                isMobile: true,
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: 50), // Timeline spacer
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0.0 : 40.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        experience.role,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        experience.companyWithLocation,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        experience.duration,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                      const SizedBox(height: 12),
                      _buildHighlightsList(
                        context,
                        experience.highlights,
                        isMobile: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }

    // Desktop/Tablet Layout: 3 Columns
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left: Company & Duration
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: 48.0,
                top: 4.0,
                bottom: isLast ? 0.0 : 64.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    experience.companyWithLocation,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    experience.duration,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
          ),

          // Middle: Timeline Node
          SizedBox(
            width: 80,
            child: CustomPaint(
              painter: TimelinePainter(
                isActive: experience.isCurrent,
                isFirst: isFirst,
                isLast: isLast,
                isMobile: false,
              ),
            ),
          ),

          // Right: Role & Highlights
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: 48.0,
                bottom: isLast ? 0.0 : 64.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    experience.role,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  _buildHighlightsList(
                    context,
                    experience.highlights,
                    isMobile: false,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlightsList(
    BuildContext context,
    List<String> highlights, {
    required bool isMobile,
  }) {
    final textStyle = (isMobile
            ? Theme.of(context).textTheme.bodyMedium
            : Theme.of(context).textTheme.titleMedium)
        ?.copyWith(
      color: AppColors.textSecondary,
      height: 1.5,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: highlights
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: EdgeInsets.only(
                      top: isMobile ? 8.0 : 10.0,
                      right: 12.0,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.primaryAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(item, style: textStyle),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class TimelinePainter extends CustomPainter {
  final bool isActive;
  final bool isFirst;
  final bool isLast;
  final bool isMobile;

  TimelinePainter({
    required this.isActive,
    required this.isFirst,
    required this.isLast,
    required this.isMobile,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double centerX = size.width / 2;
    // Align node vertically with text. Trial value; might need adjustment
    final double nodeY = isMobile ? 24.0 : 20.0; 
    
    final Paint linePaint = Paint()
      ..color = AppColors.textSecondary
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final Paint nodePaint = Paint()
      ..color = isActive ? AppColors.primaryAccent : AppColors.textPrimary
      ..style = PaintingStyle.fill;
      
    final Paint dashedBorderPaint = Paint()
      ..color = AppColors.textSecondary
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // 1. Draw connecting lines
    double dashWidth = 4, dashSpace = 4;

    // Top line (if not first)
    if (!isFirst) {
      double startY = 0;
      while (startY < nodeY - 20) {
        canvas.drawLine(Offset(centerX, startY), Offset(centerX, startY + dashWidth), linePaint);
        startY += dashWidth + dashSpace;
      }
    }

    // Bottom line (if not last)
    if (!isLast) {
      double startY = nodeY + 20;
      while (startY < size.height) {
        canvas.drawLine(Offset(centerX, startY), Offset(centerX, startY + dashWidth), linePaint);
        startY += dashWidth + dashSpace;
      }
    }

    // 2. Draw Node
    const double nodeRadius = 12.0; // Inner circle
    const double borderRadius = 18.0; // Outer dashed circle

    // Inner filled circle
    canvas.drawCircle(Offset(centerX, nodeY), nodeRadius, nodePaint);

    // Outer dashed circle
    final Path circlePath = Path()
      ..addOval(Rect.fromCircle(center: Offset(centerX, nodeY), radius: borderRadius));
    
    // Custom logic to dash a circle
    PathMetrics pathMetrics = circlePath.computeMetrics();
    for (PathMetric pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        Path extractPath = pathMetric.extractPath(distance, distance + dashWidth);
        canvas.drawPath(extractPath, dashedBorderPaint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant TimelinePainter oldDelegate) {
    return oldDelegate.isActive != isActive ||
           oldDelegate.isFirst != isFirst ||
           oldDelegate.isLast != isLast ||
           oldDelegate.isMobile != isMobile;
  }
}
