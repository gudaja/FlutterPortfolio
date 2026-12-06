import 'package:flutter/material.dart';
import 'package:portfolio/l10n/app_localizations.dart';
import 'package:portfolio/providers/language_provider.dart';
import 'package:portfolio/utils/app_theme.dart';
import 'package:portfolio/widgets/primitives.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/link.dart';
import 'package:url_launcher/url_launcher.dart';

class NavItem {
  const NavItem(this.label, VoidCallback this.onTap) : url = null;

  /// Opens [url] in a new tab instead of scrolling the page.
  const NavItem.link(this.label, String this.url) : onTap = null;

  final String label;
  final VoidCallback? onTap;
  final String? url;

  void activate() {
    if (url case final url?) {
      launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
    } else {
      onTap!();
    }
  }
}

class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.items, required this.onLogoTap});

  final List<NavItem> items;
  final VoidCallback onLogoTap;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < AppLayout.compact;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: ContentWidth(
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              Flexible(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: _Logo(onTap: onLogoTap),
                ),
              ),
              if (!compact)
                for (final item in items) _NavLink(item: item),
              const SizedBox(width: 8),
              const _LanguageToggle(),
              if (compact) ...[
                const SizedBox(width: 4),
                PopupMenuButton<NavItem>(
                  tooltip: l10n.menu,
                  icon: const Icon(Icons.menu_rounded, color: AppColors.text),
                  position: PopupMenuPosition.under,
                  onSelected: (item) => item.activate(),
                  itemBuilder: (context) => [
                    for (final item in items)
                      PopupMenuItem(value: item, child: Text(item.label)),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        minimumSize: const Size(0, 44),
        overlayColor: Colors.transparent,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text.rich(
          const TextSpan(
            children: [
              TextSpan(
                text: 'u#',
                style: TextStyle(color: AppColors.accent),
              ),
              TextSpan(text: '-dev'),
              TextSpan(
                text: ':~\$',
                style: TextStyle(color: AppColors.muted),
              ),
            ],
          ),
          style: AppText.mono.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.item});

  final NavItem item;

  @override
  Widget build(BuildContext context) {
    final url = item.url;
    if (url == null) return _button(item.onTap);
    return Link(
      uri: Uri.parse(url),
      target: LinkTarget.blank,
      builder: (context, followLink) => _button(followLink),
    );
  }

  Widget _button(VoidCallback? onPressed) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 12),
        ),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        textStyle: WidgetStatePropertyAll(AppText.mono),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.focused)
              ? AppColors.accent
              : AppColors.muted,
        ),
      ),
      child: Text(item.label),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  const _LanguageToggle();

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final isPolish = language.locale.languageCode == 'pl';
    final l10n = AppLocalizations.of(context)!;

    TextSpan code(String text, bool active) => TextSpan(
      text: text,
      style: TextStyle(color: active ? AppColors.text : AppColors.muted),
    );

    return Tooltip(
      message: l10n.changeLanguage,
      child: OutlinedButton(
        onPressed: language.toggle,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          overlayColor: AppColors.accent,
          textStyle: AppText.mono,
        ),
        child: Text.rich(
          TextSpan(
            children: [
              code('EN', !isPolish),
              code(' / ', false),
              code('PL', isPolish),
            ],
          ),
        ),
      ),
    );
  }
}
