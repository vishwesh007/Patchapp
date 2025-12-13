/// Patch Tab Bar
/// Premium horizontal scrolling tab bar with glassmorphic indicators
library;

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:patch_parser/models/patch_tab_config.dart';

/// Glassmorphic tab bar for patch creator
class PatchTabBar extends StatefulWidget {
  final List<PatchTabConfig> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final ValueChanged<int>? onTabClosed;
  final VoidCallback? onAddPressed;
  final bool showCloseButton;
  final bool showAddButton;

  const PatchTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
    this.onTabClosed,
    this.onAddPressed,
    this.showCloseButton = true,
    this.showAddButton = true,
  });

  @override
  State<PatchTabBar> createState() => _PatchTabBarState();
}

class _PatchTabBarState extends State<PatchTabBar> {
  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(PatchTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Auto-scroll to selected tab
    if (widget.selectedIndex != oldWidget.selectedIndex) {
      _scrollToSelected();
    }
  }

  void _scrollToSelected() {
    if (!_scrollController.hasClients) return;

    const itemWidth = 100.0;
    final scrollOffset = (widget.selectedIndex * itemWidth) -
        (_scrollController.position.viewportDimension / 2) +
        (itemWidth / 2);

    _scrollController.animateTo(
      scrollOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutQuint,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 48,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: theme.dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // Tabs
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              physics: const BouncingScrollPhysics(),
              itemCount: widget.tabs.length,
              itemBuilder: (context, index) {
                final tab = widget.tabs[index];
                final isSelected = index == widget.selectedIndex;

                return _TabItem(
                  config: tab,
                  isSelected: isSelected,
                  onTap: () => widget.onTabSelected(index),
                  onClose: widget.showCloseButton && widget.onTabClosed != null
                      ? () => widget.onTabClosed!(index)
                      : null,
                );
              },
            ),
          ),

          // Add button
          if (widget.showAddButton && widget.onAddPressed != null)
            _AddTabButton(onPressed: widget.onAddPressed!),
        ],
      ),
    );
  }
}

/// Individual tab item
class _TabItem extends StatefulWidget {
  final PatchTabConfig config;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onClose;

  const _TabItem({
    required this.config,
    required this.isSelected,
    required this.onTap,
    this.onClose,
  });

  @override
  State<_TabItem> createState() => _TabItemState();
}

class _TabItemState extends State<_TabItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = widget.config.color;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutQuint,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: widget.isSelected
                ? color.withOpacity(0.15)
                : Colors.transparent,
            border: Border.all(
              color:
                  widget.isSelected ? color.withOpacity(0.3) : Colors.transparent,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Icon(
                widget.config.icon,
                size: 16,
                color: widget.isSelected
                    ? color
                    : theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 6),

              // Label
              Text(
                widget.config.shortTitle,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                      widget.isSelected ? FontWeight.w500 : FontWeight.w400,
                  color: widget.isSelected
                      ? color
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),

              // Close button
              if (widget.onClose != null && widget.isSelected) ...[
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: widget.onClose,
                  child: Icon(
                    Icons.close,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Add tab button
class _AddTabButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _AddTabButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.colorScheme.primary.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Icon(
              Icons.add,
              size: 18,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}

/// Block type selector bottom sheet
class BlockTypeSelectorSheet extends StatelessWidget {
  final ValueChanged<PatchTabType> onTypeSelected;

  const BlockTypeSelectorSheet({
    super.key,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.dividerColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                Text(
                  'Add Block',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
          ),


          // Grid of block types
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: PatchTabType.values
                  .where((t) => t != PatchTabType.about)
                  .map((type) {
                return _BlockTypeChip(
                  type: type,
                  onTap: () {
                    onTypeSelected(type);
                  },
                );
              }).toList(),
            ),
          ),

          // Safe area padding
          SizedBox(height: MediaQuery.of(context).padding.bottom + 12),
        ],
      ),
    );
  }

  /// Show as bottom sheet
  static Future<PatchTabType?> show(BuildContext context) {
    PatchTabType? selectedType;
    return showModalBottomSheet<PatchTabType>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return BlockTypeSelectorSheet(
          onTypeSelected: (type) {
            selectedType = type;
            Navigator.of(context).pop(type);
          },
        );
      },
    );
  }
}

/// Block type selection chip
class _BlockTypeChip extends StatelessWidget {
  final PatchTabType type;
  final VoidCallback onTap;

  const _BlockTypeChip({
    required this.type,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = type.color;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: color.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    type.icon,
                    size: 18,
                    color: color,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    type.displayName,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
