import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> with TickerProviderStateMixin {
  static const Cubic _revealCurve = Cubic(0.22, 1.0, 0.36, 1.0);

  late final AnimationController _hoverController;
  late final AnimationController _waveController;

  late final Animation<double> _auraOpacity;
  late final Animation<double> _auraScale;
  late final Animation<double> _pillOpacity;
  late final Animation<double> _pillOffsetY;
  late final Animation<double> _pillScale;
  late final Animation<double> _handOpacity;
  late final Animation<double> _handScale;
  late final Animation<double> _handOffsetY;
  late final Animation<double> _underlineScaleX;
  late final Animation<double> _line1OffsetY;
  late final Animation<double> _line2OffsetY;
  late final Animation<double> _line3OffsetY;
  late final Animation<double> _waveAngle;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
      reverseDuration: const Duration(milliseconds: 280),
    );
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1020),
    );

    _auraOpacity = Tween<double>(begin: 0.0, end: 0.85).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeOut),
    );
    _auraScale = Tween<double>(begin: 0.9, end: 1.05).animate(
      CurvedAnimation(parent: _hoverController, curve: _revealCurve),
    );

    _pillOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOut),
      ),
    );
    _pillOffsetY = Tween<double>(begin: 10.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.0, 0.85, curve: _revealCurve),
      ),
    );
    _pillScale = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.0, 0.85, curve: _revealCurve),
      ),
    );

    _handOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
      ),
    );
    _handScale = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.0, 0.85, curve: _revealCurve),
      ),
    );
    _handOffsetY = Tween<double>(begin: 4.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.0, 0.85, curve: _revealCurve),
      ),
    );

    _underlineScaleX = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.14, 1.0, curve: _revealCurve),
      ),
    );

    _line1OffsetY = Tween<double>(begin: 0.0, end: -4.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.0, 0.9, curve: _revealCurve),
      ),
    );
    _line2OffsetY = Tween<double>(begin: 0.0, end: -3.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.10, 0.95, curve: _revealCurve),
      ),
    );
    _line3OffsetY = Tween<double>(begin: 0.0, end: -2.0).animate(
      CurvedAnimation(
        parent: _hoverController,
        curve: const Interval(0.19, 1.0, curve: _revealCurve),
      ),
    );

    // Matches the HTML hand-wave keyframes after a brief 120ms entrance delay.
    _waveAngle = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween<double>(0.0), weight: 12),
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: _degToRad(18)), weight: 13.5),
      TweenSequenceItem(tween: Tween<double>(begin: _degToRad(18), end: _degToRad(-10)), weight: 13.5),
      TweenSequenceItem(tween: Tween<double>(begin: _degToRad(-10), end: _degToRad(16)), weight: 13.5),
      TweenSequenceItem(tween: Tween<double>(begin: _degToRad(16), end: _degToRad(-6)), weight: 13.5),
      TweenSequenceItem(tween: Tween<double>(begin: _degToRad(-6), end: _degToRad(10)), weight: 13.5),
      TweenSequenceItem(tween: Tween<double>(begin: _degToRad(10), end: 0.0), weight: 20.5),
    ]).animate(
      CurvedAnimation(parent: _waveController, curve: Curves.easeInOut),
    );
  }

  static double _degToRad(double degrees) => degrees * (math.pi / 180.0);

  @override
  void dispose() {
    _hoverController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  void _handleHoverChanged(bool isHovered) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (isHovered) {
      _hoverController.forward();
      if (!reduceMotion) {
        _waveController.forward(from: 0);
      }
    } else {
      _hoverController.reverse();
      _waveController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final bodyLarge = Theme.of(context).textTheme.bodyLarge;
    final displayLarge = Theme.of(context).textTheme.displayLarge;

    return Container(
      height: MediaQuery.of(context).size.height,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 820),
        child: MouseRegion(
          onEnter: (_) => _handleHoverChanged(true),
          onExit: (_) => _handleHoverChanged(false),
          child: AnimatedBuilder(
            animation: Listenable.merge([_hoverController, _waveController]),
            builder: (context, _) {
              final double enterAngle = reduceMotion ? 0.0 : _degToRad(-12) * (1.0 - _handOpacity.value);
              final double waveAngle = reduceMotion ? 0.0 : _waveAngle.value;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    // Soft radial aura revealed behind the hero text on hover
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Opacity(
                          opacity: _auraOpacity.value,
                          child: Transform.scale(
                            scale: reduceMotion ? 1.0 : _auraScale.value,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    AppColors.primaryAccent.withValues(alpha: 0.24),
                                    AppColors.primaryAccent.withValues(alpha: 0.08),
                                    Colors.transparent,
                                  ],
                                  stops: const [0.0, 0.52, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Line 1: Eyebrow + animated underline + waving hand
                        Transform.translate(
                          offset: Offset(0, reduceMotion ? 0.0 : _line1OffsetY.value),
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.center,
                            children: [
                              // Floating greeting pill revealed above the eyebrow on hover
                              Positioned(
                                top: -44,
                                child: IgnorePointer(
                                  child: Opacity(
                                    opacity: _pillOpacity.value,
                                    child: Transform.translate(
                                      offset: Offset(0, reduceMotion ? 0.0 : _pillOffsetY.value),
                                      child: Transform.scale(
                                        scale: reduceMotion ? 1.0 : _pillScale.value,
                                        child: _GreetingPill(),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    "Hi, I'm ",
                                    style: bodyLarge?.copyWith(
                                      fontSize: isMobile ? 18 : 24,
                                    ),
                                  ),
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Text(
                                        "Haq",
                                        style: bodyLarge?.copyWith(
                                          fontSize: isMobile ? 25 : 30,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      Positioned(
                                        left: 0,
                                        right: 0,
                                        bottom: -2,
                                        child: Transform.scale(
                                          scaleX: reduceMotion ? _hoverController.value : _underlineScaleX.value,
                                          alignment: Alignment.centerLeft,
                                          child: Container(
                                            height: 2,
                                            decoration: BoxDecoration(
                                              color: AppColors.secondaryAccent,
                                              borderRadius: BorderRadius.circular(999),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              Positioned(
                                right: isMobile ? -30 : -36,
                                child: IgnorePointer(
                                  child: Opacity(
                                    opacity: _handOpacity.value,
                                    child: Transform.translate(
                                      offset: Offset(0, reduceMotion ? 0.0 : _handOffsetY.value),
                                      child: Transform.scale(
                                        scale: reduceMotion ? 1.0 : _handScale.value,
                                        child: Transform.rotate(
                                          angle: enterAngle + waveAngle,
                                          alignment: const Alignment(0.4, 0.6),
                                          child: Icon(
                                            Icons.waving_hand_rounded,
                                            size: isMobile ? 22 : 26,
                                            color: AppColors.secondaryAccent,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Line 2: Main headline
                        Transform.translate(
                          offset: Offset(0, reduceMotion ? 0.0 : _line2OffsetY.value),
                          child: Text(
                            "A Software Engineer.",
                            style: displayLarge?.copyWith(
                              fontSize: isMobile
                                  ? 40
                                  : isTablet
                                      ? 52
                                      : 64,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Line 3: Subtitle
                        Transform.translate(
                          offset: Offset(0, reduceMotion ? 0.0 : _line3OffsetY.value),
                          child: Text(
                            "Building beautiful, high-performance apps across all platforms.",
                            style: bodyLarge?.copyWith(
                              fontSize: isMobile ? 16 : 24,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _GreetingPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.auto_awesome_rounded,
            size: 14,
            color: AppColors.secondaryAccent,
          ),
          const SizedBox(width: 4),
          Text(
            'Nice to meet you',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.secondaryAccent,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
          ),
        ],
      ),
    );
  }
}
