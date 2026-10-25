import 'dart:async';

import 'package:flutter/material.dart';
import 'package:portfolio/data/portfolio_data.dart';
import 'package:portfolio/l10n/app_localizations.dart';
import 'package:portfolio/utils/app_theme.dart';
import 'package:portfolio/widgets/primitives.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onProjectsPressed,
    required this.onContactPressed,
  });

  final VoidCallback onProjectsPressed;
  final VoidCallback onContactPressed;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < AppLayout.compact;

    final intro = _Intro(
      titleSize: compact
          ? (width * 0.085).clamp(26.0, 44.0)
          : (width * 0.05).clamp(36.0, 60.0),
      onProjectsPressed: onProjectsPressed,
      onContactPressed: onContactPressed,
    );

    return ContentWidth(
      child: Padding(
        padding: EdgeInsets.only(top: compact ? 56 : 96, bottom: 80),
        child: compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  intro,
                  const SizedBox(height: 40),
                  const _StatusTerminal(),
                ],
              )
            : Row(
                children: [
                  Expanded(child: intro),
                  const SizedBox(width: 48),
                  const Expanded(child: _StatusTerminal()),
                ],
              ),
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({
    required this.titleSize,
    required this.onProjectsPressed,
    required this.onContactPressed,
  });

  final double titleSize;
  final VoidCallback onProjectsPressed;
  final VoidCallback onContactPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final titleStyle = AppText.mono.copyWith(
      fontSize: titleSize,
      fontWeight: FontWeight.w700,
      height: 1.08,
      letterSpacing: -0.02 * titleSize,
      color: AppColors.heading,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '\$ whoami',
          style: AppText.mono.copyWith(color: AppColors.accent),
        ),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: l10n.heroTitle),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: BlinkingCursor(
                    child: Text(
                      '_',
                      style: titleStyle.copyWith(color: AppColors.accent),
                    ),
                  ),
                ),
              ],
            ),
            style: titleStyle,
          ),
        ),
        const SizedBox(height: 28),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            l10n.heroDescription,
            style: AppText.body.copyWith(fontSize: 18, height: 1.6),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            CommandButton(
              label: './projects',
              onPressed: onProjectsPressed,
              variant: CommandButtonVariant.filled,
            ),
            CommandButton(label: './contact', onPressed: onContactPressed),
          ],
        ),
      ],
    );
  }
}

/// Fake terminal window printing `status.yaml` line by line.
class _StatusTerminal extends StatefulWidget {
  const _StatusTerminal();

  @override
  State<_StatusTerminal> createState() => _StatusTerminalState();
}

class _StatusTerminalState extends State<_StatusTerminal> {
  Timer? _timer;
  int _shownLines = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_timer != null || _shownLines > 0) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _shownLines = 1 << 10;
      return;
    }
    _timer = Timer.periodic(const Duration(milliseconds: 160), (timer) {
      setState(() => _shownLines++);
      if (_shownLines > 12) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const years = PortfolioData.yearsOfExperience;

    final lines = <Widget>[
      _command('cat status.yaml'),
      _keyValue('location', PortfolioData.location),
      _keyValue('remote', l10n.remoteOpen, valueColor: AppColors.amber),
      _keyValue('stack', '[${PortfolioData.statusStack.join(', ')}]'),
      if (years != null) ...[
        const SizedBox(height: 8),
        _command('uptime'),
        Text(l10n.uptimeYears(years), style: AppText.mono),
      ],
      const SizedBox(height: 8),
      Row(
        children: [
          Text('\$ ', style: AppText.mono.copyWith(color: AppColors.accent)),
          BlinkingCursor(
            child: Container(width: 9, height: 18, color: AppColors.accent),
          ),
        ],
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.borderStrong,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    'lukasz@u#-dev: ~',
                    overflow: TextOverflow.ellipsis,
                    style: AppText.mono.copyWith(
                      fontSize: 13,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < lines.length; i++)
                  AnimatedOpacity(
                    opacity: i < _shownLines ? 1 : 0,
                    duration: const Duration(milliseconds: 120),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: lines[i],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _command(String command) => Text.rich(
    TextSpan(
      children: [
        const TextSpan(
          text: '\$ ',
          style: TextStyle(color: AppColors.accent),
        ),
        TextSpan(text: command),
      ],
    ),
    style: AppText.mono,
  );

  Widget _keyValue(String key, String value, {Color? valueColor}) => Text.rich(
    TextSpan(
      children: [
        TextSpan(text: '$key: '),
        TextSpan(
          text: value,
          style: TextStyle(color: valueColor ?? AppColors.text),
        ),
      ],
    ),
    style: AppText.mono.copyWith(color: AppColors.muted),
  );
}
