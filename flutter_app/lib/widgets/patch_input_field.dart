/// Patch Input Field
/// Premium glassmorphic input with optional line numbers and code font
library;

import 'dart:ui';
import 'package:flutter/material.dart';

/// Premium glassmorphic input field for patch content
class PatchInputField extends StatefulWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final bool multiline;
  final bool showLineNumbers;
  final bool codeFont;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final bool autofocus;
  final String? errorText;

  const PatchInputField({
    super.key,
    required this.label,
    this.hint,
    required this.controller,
    this.multiline = false,
    this.showLineNumbers = false,
    this.codeFont = false,
    this.readOnly = false,
    this.maxLines,
    this.minLines,
    this.onChanged,
    this.onTap,
    this.suffixIcon,
    this.prefixIcon,
    this.focusNode,
    this.keyboardType,
    this.autofocus = false,
    this.errorText,
  });

  @override
  State<PatchInputField> createState() => _PatchInputFieldState();
}

class _PatchInputFieldState extends State<PatchInputField> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    } else {
      _focusNode.removeListener(_onFocusChange);
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final surface = theme.colorScheme.surface;
    final border = theme.dividerColor;

    final effectiveMaxLines =
        widget.multiline ? (widget.maxLines ?? 8) : widget.maxLines ?? 1;
    final effectiveMinLines = widget.multiline ? (widget.minLines ?? 3) : 1;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutQuint,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.errorText != null
              ? theme.colorScheme.error
              : _isFocused
                  ? primary
                  : border,
          width: _isFocused ? 1.5 : 1,
        ),
        boxShadow: _isFocused
            ? [
                BoxShadow(
                  color: primary.withOpacity(0.15),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: surface.withOpacity(0.6),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Line numbers
                if (widget.showLineNumbers && widget.multiline)
                  _buildLineNumbers(),

                // Main input
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focusNode,
                    readOnly: widget.readOnly,
                    autofocus: widget.autofocus,
                    maxLines: effectiveMaxLines,
                    minLines: effectiveMinLines,
                    keyboardType: widget.keyboardType ??
                        (widget.multiline
                            ? TextInputType.multiline
                            : TextInputType.text),
                    onChanged: widget.onChanged,
                    onTap: widget.onTap,
                    style: TextStyle(
                      fontFamily: widget.codeFont ? 'monospace' : null,
                      fontSize: widget.codeFont ? 13 : 14,
                      height: widget.codeFont ? 1.5 : null,
                      color: theme.colorScheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      labelText: widget.label,
                      hintText: widget.hint,
                      errorText: widget.errorText,
                      prefixIcon: widget.prefixIcon,
                      suffixIcon: widget.suffixIcon,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: widget.multiline ? 16 : 12,
                      ),
                      labelStyle: TextStyle(
                        color: _isFocused
                            ? primary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                      hintStyle: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant
                            .withOpacity(0.5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLineNumbers() {
    final lineCount = '\n'.allMatches(widget.controller.text).length + 1;
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: theme.dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(lineCount, (i) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              '${i + 1}',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                height: 1.5,
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Simple glass card wrapper
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? borderColor;
  final double borderRadius;
  final double blur;
  final double opacity;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderColor,
    this.borderRadius = 12,
    this.blur = 10,
    this.opacity = 0.08,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final border = borderColor ?? theme.dividerColor;

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: border, width: 0.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius - 0.5),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(opacity),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Glass switch widget
class GlassSwitch extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? subtitle;

  const GlassSwitch({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodyLarge,
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
