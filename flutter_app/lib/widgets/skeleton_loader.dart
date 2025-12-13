/// Skeletal Loading Components
/// Premium shimmer loading states for all screens
library;

import 'package:flutter/material.dart';

/// Shimmer effect widget
class ShimmerEffect extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const ShimmerEffect({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  State<ShimmerEffect> createState() => _ShimmerEffectState();
}

class _ShimmerEffectState extends State<ShimmerEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();

    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final surfaceVariant =
        Theme.of(context).colorScheme.surfaceContainerHighest;
    final surface = Theme.of(context).colorScheme.surface;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                surfaceVariant,
                surface.withOpacity(0.5),
                surfaceVariant,
              ],
              stops: [
                _animation.value - 0.3,
                _animation.value,
                _animation.value + 0.3,
              ].map((s) => s.clamp(0.0, 1.0)).toList(),
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Skeleton loader components
class SkeletonLoader extends StatelessWidget {
  const SkeletonLoader._();

  /// Input field skeleton
  static Widget inputField({
    double height = 56,
    double? width,
    double borderRadius = 8,
  }) {
    return ShimmerEffect(
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D30),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  /// Card skeleton
  static Widget card({
    double height = 120,
    double? width,
    double borderRadius = 12,
  }) {
    return ShimmerEffect(
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D30),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  /// Text line skeleton
  static Widget textLine({
    double height = 16,
    double? width,
    double borderRadius = 4,
  }) {
    return ShimmerEffect(
      child: Container(
        height: height,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D30),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  /// Tab bar skeleton
  static Widget tabBar({int tabCount = 4}) {
    return ShimmerEffect(
      child: SizedBox(
        height: 48,
        child: Row(
          children: List.generate(tabCount, (i) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                width: 80,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF2D2D30),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  /// List skeleton
  static Widget list({
    int itemCount = 5,
    double itemHeight = 72,
    double spacing = 8,
  }) {
    return Column(
      children: List.generate(itemCount, (i) {
        return Padding(
          padding: EdgeInsets.only(bottom: i < itemCount - 1 ? spacing : 0),
          child: card(height: itemHeight),
        );
      }),
    );
  }

  /// Form skeleton (multiple input fields)
  static Widget form({int fieldCount = 4}) {
    return Column(
      children: List.generate(fieldCount, (i) {
        return Padding(
          padding: EdgeInsets.only(bottom: i < fieldCount - 1 ? 16 : 0),
          child: inputField(),
        );
      }),
    );
  }

  /// Circle avatar skeleton
  static Widget avatar({double size = 48}) {
    return ShimmerEffect(
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: Color(0xFF2D2D30),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  /// Action button skeleton
  static Widget button({
    double height = 48,
    double width = 120,
    double borderRadius = 8,
  }) {
    return ShimmerEffect(
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D30),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

/// Full page skeleton loader
class PageSkeleton extends StatelessWidget {
  final int inputCount;
  final bool showTabs;
  final bool showButtons;

  const PageSkeleton({
    super.key,
    this.inputCount = 4,
    this.showTabs = true,
    this.showButtons = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showTabs) ...[
            SkeletonLoader.tabBar(),
            const SizedBox(height: 24),
          ],
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(inputCount, (i) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: SkeletonLoader.inputField(),
                  );
                }),
              ),
            ),
          ),
          if (showButtons) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: SkeletonLoader.button()),
                const SizedBox(width: 16),
                Expanded(child: SkeletonLoader.button()),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
