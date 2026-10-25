import 'dart:async';

import 'package:flutter/material.dart';
import 'package:portfolio/utils/app_theme.dart';
import 'package:url_launcher/link.dart';

/// Centers [child] in the page column with the standard side gutter.
class ContentWidth extends StatelessWidget {
  const ContentWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppLayout.maxContentWidth),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppLayout.gutter),
          child: child,
        ),
      ),
    );
  }
}

/// A page section separated from the previous one by a hairline,
/// optionally headed by a shell-style label such as `$ ls -l ~/stack`.
class PageSection extends StatelessWidget {
  const PageSection({
    super.key,
    required this.child,
    this.label,
    this.padding = const EdgeInsets.symmetric(vertical: 48),
  });

  final Widget child;
  final String? label;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ContentWidth(
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (label != null) ...[
              Text(label!, style: AppText.sectionLabel),
              const SizedBox(height: 24),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

enum CommandButtonVariant { filled, outlined, surface }

/// Monospace button used for CTAs and contact links. Pass [url] to render a
/// real link (opens in a new tab on web), or [onPressed] for in-page actions.
class CommandButton extends StatelessWidget {
  const CommandButton({
    super.key,
    required this.label,
    this.onPressed,
    this.url,
    this.variant = CommandButtonVariant.outlined,
  }) : assert(onPressed != null || url != null);

  final String label;
  final VoidCallback? onPressed;
  final String? url;
  final CommandButtonVariant variant;

  ButtonStyle get _style {
    final filled = variant == CommandButtonVariant.filled;
    return ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(0, 48)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      textStyle: WidgetStatePropertyAll(
        AppText.mono.copyWith(
          fontSize: 15,
          fontWeight: filled ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (filled) return AppColors.background;
        return states.contains(WidgetState.hovered)
            ? AppColors.accent
            : AppColors.text;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        final hovered = states.contains(WidgetState.hovered);
        return switch (variant) {
          CommandButtonVariant.filled =>
            hovered ? AppColors.accentHover : AppColors.accent,
          CommandButtonVariant.surface => AppColors.surface,
          CommandButtonVariant.outlined => Colors.transparent,
        };
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (filled) return BorderSide.none;
        final active =
            states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused);
        return BorderSide(
          color: active
              ? AppColors.accent
              : variant == CommandButtonVariant.surface
              ? AppColors.border
              : AppColors.borderStrong,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget button(VoidCallback? onTap) =>
        TextButton(onPressed: onTap, style: _style, child: Text(label));

    if (url == null) return button(onPressed);
    final uri = Uri.parse(url!);
    return Link(
      uri: uri,
      target: uri.scheme == 'mailto' ? LinkTarget.self : LinkTarget.blank,
      builder: (context, followLink) => button(followLink),
    );
  }
}

/// Blinks [child] like a terminal cursor. Stays solid when the platform asks
/// for reduced motion.
class BlinkingCursor extends StatefulWidget {
  const BlinkingCursor({super.key, required this.child});

  final Widget child;

  @override
  State<BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<BlinkingCursor> {
  Timer? _timer;
  bool _visible = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    _visible = true;
    if (!MediaQuery.disableAnimationsOf(context)) {
      _timer = Timer.periodic(
        const Duration(milliseconds: 530),
        (_) => setState(() => _visible = !_visible),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Opacity(opacity: _visible ? 1 : 0, child: widget.child),
    );
  }
}
