import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ProjectImageCarousel extends StatefulWidget {
  final List<String> images;
  final double height;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final Color backgroundColor;
  final bool showGradientOverlay;
  final bool enableHoverZoom;
  final VoidCallback? onTapImage;
  final Widget? topOverlay;
  final Widget? bottomLeadingOverlay;

  const ProjectImageCarousel({
    super.key,
    required this.images,
    required this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    this.backgroundColor = AppColors.backgroundDark,
    this.showGradientOverlay = false,
    this.enableHoverZoom = false,
    this.onTapImage,
    this.topOverlay,
    this.bottomLeadingOverlay,
  });

  @override
  State<ProjectImageCarousel> createState() => _ProjectImageCarouselState();
}

class _ProjectImageCarouselState extends State<ProjectImageCarousel> {
  late final PageController _pageController;
  int _currentIndex = 0;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void didUpdateWidget(covariant ProjectImageCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(oldWidget.images, widget.images)) {
      _currentIndex = 0;
      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    if (index < 0 || index >= widget.images.length) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.images;

    return MouseRegion(
      cursor: widget.onTapImage != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.grab,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: ClipRRect(
        borderRadius: widget.borderRadius,
        child: Container(
          height: widget.height,
          color: widget.backgroundColor,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (images.isEmpty)
                const Center(
                  child: Icon(
                    Icons.apps_rounded,
                    size: 56,
                    color: AppColors.textSecondary,
                  ),
                )
              else
                ScrollConfiguration(
                  behavior: ScrollConfiguration.of(context).copyWith(
                    dragDevices: const {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                      PointerDeviceKind.trackpad,
                    },
                  ),
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: images.length,
                    onPageChanged: (index) {
                      setState(() => _currentIndex = index);
                    },
                    itemBuilder: (context, index) {
                      final imageWidget = Image.asset(
                        images[index],
                        fit: widget.fit,
                        width: double.infinity,
                        height: double.infinity,
                      );

                      final content = widget.enableHoverZoom
                          ? AnimatedScale(
                              scale: _isHovered ? 1.03 : 1.0,
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeOutCubic,
                              child: imageWidget,
                            )
                          : imageWidget;

                      if (widget.onTapImage == null) {
                        return content;
                      }

                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: widget.onTapImage,
                        child: content,
                      );
                    },
                  ),
                ),

              if (widget.showGradientOverlay)
                IgnorePointer(
                  child: DecoratedBox(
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
                ),

              if (widget.topOverlay != null)
                Positioned(
                  top: 16,
                  left: 16,
                  right: 16,
                  child: widget.topOverlay!,
                ),

              // Previous / Next Arrows when multiple images exist
              if (images.length > 1) ...[
                Positioned(
                  left: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _buildNavArrow(
                      icon: Icons.chevron_left_rounded,
                      enabled: _currentIndex > 0,
                      onTap: () => _goToPage(_currentIndex - 1),
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _buildNavArrow(
                      icon: Icons.chevron_right_rounded,
                      enabled: _currentIndex < images.length - 1,
                      onTap: () => _goToPage(_currentIndex + 1),
                    ),
                  ),
                ),
              ],

              // Bottom Overlays & Carousel Dots
              if (widget.bottomLeadingOverlay != null || images.length > 1)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 14,
                  child: Row(
                    mainAxisAlignment: widget.bottomLeadingOverlay != null
                        ? MainAxisAlignment.spaceBetween
                        : MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (widget.bottomLeadingOverlay != null)
                        Expanded(child: widget.bottomLeadingOverlay!),
                      if (widget.bottomLeadingOverlay != null &&
                          images.length > 1)
                        const SizedBox(width: 12),
                      if (images.length > 1) _buildDotsIndicator(images.length),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavArrow({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: enabled ? (_isHovered ? 0.95 : 0.72) : 0.25,
      child: MouseRegion(
        cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: GestureDetector(
          onTap: enabled ? onTap : null,
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.58),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.28),
              ),
            ),
            child: Icon(
              icon,
              size: 20,
              color: AppColors.backgroundLight,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDotsIndicator(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.22),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...List.generate(count, (index) {
            final isActive = index == _currentIndex;
            return GestureDetector(
              onTap: () => _goToPage(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: isActive ? 18 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.primaryAccent
                        : Colors.white.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(width: 6),
          Text(
            '${_currentIndex + 1}/$count',
            style: const TextStyle(
              color: AppColors.backgroundLight,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
