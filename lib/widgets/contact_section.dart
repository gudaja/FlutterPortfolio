import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio/data/portfolio_data.dart';
import 'package:portfolio/l10n/app_localizations.dart';
import 'package:portfolio/utils/app_theme.dart';
import 'package:portfolio/widgets/primitives.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _copyEmail(BuildContext context) async {
    final message = AppLocalizations.of(context)!.emailCopied;
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(const ClipboardData(text: PortfolioData.email));
    messenger.showSnackBar(SnackBar(content: Text('✓ $message')));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final titleSize = (MediaQuery.sizeOf(context).width * 0.04).clamp(
      28.0,
      44.0,
    );

    return PageSection(
      padding: const EdgeInsets.only(top: 64, bottom: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: l10n.contactTitle),
                  const TextSpan(
                    text: '.',
                    style: TextStyle(color: AppColors.accent),
                  ),
                ],
              ),
              style: AppText.mono.copyWith(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                height: 1.15,
                color: AppColors.heading,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // Keeps the copy icon next to the address when the row wraps.
              Wrap(
                spacing: 4,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const CommandButton(
                    label: '\$ mail ${PortfolioData.email}',
                    url: 'mailto:${PortfolioData.email}',
                    variant: CommandButtonVariant.surface,
                  ),
                  IconButton(
                    tooltip: l10n.copyEmail,
                    onPressed: () => _copyEmail(context),
                    icon: const Icon(Icons.content_copy_rounded, size: 18),
                    color: AppColors.muted,
                    hoverColor: AppColors.surface,
                    constraints: const BoxConstraints.tightFor(
                      width: 44,
                      height: 48,
                    ),
                  ),
                ],
              ),
              const CommandButton(
                label: 'github/${PortfolioData.githubUser}',
                url: PortfolioData.githubUrl,
                variant: CommandButtonVariant.surface,
              ),
              const CommandButton(
                label: 'linkedin',
                url: PortfolioData.linkedInUrl,
                variant: CommandButtonVariant.surface,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PageFooter extends StatelessWidget {
  const PageFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final style = AppText.mono.copyWith(fontSize: 13, color: AppColors.muted);
    return PageSection(
      padding: const EdgeInsets.only(top: 24, bottom: 40),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 24,
          runSpacing: 12,
          children: [
            Text(
              '© ${DateTime.now().year} ${PortfolioData.fullName}',
              style: style,
            ),
            Text('built with flutter · exit 0', style: style),
          ],
        ),
      ),
    );
  }
}
