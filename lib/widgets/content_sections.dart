import 'package:flutter/material.dart';
import 'package:portfolio/data/portfolio_data.dart';
import 'package:portfolio/l10n/app_localizations.dart';
import 'package:portfolio/utils/app_theme.dart';
import 'package:portfolio/widgets/primitives.dart';
import 'package:url_launcher/link.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final label = Text('# about', style: AppText.sectionLabel);
    final text = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Text(
        l10n.aboutText,
        style: AppText.body.copyWith(fontSize: 22, color: AppColors.text),
      ),
    );

    return PageSection(
      child: LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth < 720
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [label, const SizedBox(height: 20), text],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 260, child: label),
                  Expanded(child: text),
                ],
              ),
      ),
    );
  }
}

class StackSection extends StatelessWidget {
  const StackSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = PortfolioData.stack;
    final showSince = items.every((item) => item.since != null);

    return PageSection(
      label: '\$ ls -l ~/stack',
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 640;
            return Column(
              children: [
                if (wide)
                  _StackRow(
                    name: Text(l10n.stackColumnName),
                    since: showSince ? Text(l10n.stackColumnSince) : null,
                    what: Text(l10n.stackColumnWhat),
                    style: AppText.mono.copyWith(color: AppColors.muted),
                    wide: true,
                  ),
                for (final (i, item) in items.indexed)
                  _StackRow(
                    name: Text(
                      item.name,
                      style: const TextStyle(color: AppColors.accent),
                    ),
                    since: showSince
                        ? Text(
                            '${item.since}',
                            style: const TextStyle(color: AppColors.muted),
                          )
                        : null,
                    what: Text(
                      item.describe(l10n),
                      style: AppText.body.copyWith(color: AppColors.text),
                    ),
                    style: AppText.mono,
                    wide: wide,
                    last: i == items.length - 1,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StackRow extends StatelessWidget {
  const _StackRow({
    required this.name,
    required this.what,
    required this.style,
    required this.wide,
    this.since,
    this.last = false,
  });

  final Widget name;
  final Widget? since;
  final Widget what;
  final TextStyle style;
  final bool wide;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: last
            ? null
            : const Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: DefaultTextStyle(
        style: style,
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 160, child: name),
                  if (since != null) SizedBox(width: 100, child: since),
                  Expanded(child: what),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      name,
                      if (since != null) ...[const SizedBox(width: 12), since!],
                    ],
                  ),
                  const SizedBox(height: 6),
                  what,
                ],
              ),
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = PortfolioData.projects;

    return PageSection(
      label: '\$ git log --author=${PortfolioData.githubUser}',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 600 ? 2 : 1;
          final rows = <Widget>[];
          for (var start = 0; start < projects.length; start += columns) {
            final rowItems = projects.skip(start).take(columns).toList();
            rows.add(
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < columns; i++) ...[
                      if (i > 0) const SizedBox(width: 16),
                      Expanded(
                        child: i < rowItems.length
                            ? _ProjectCard(project: rowItems[i])
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }
          return Column(
            children: [
              for (final (i, row) in rows.indexed) ...[
                if (i > 0) const SizedBox(height: 16),
                row,
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.project});

  final Project project;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final project = widget.project;
    final url = project.url;

    Widget card(VoidCallback? onTap) => Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: _hovered ? AppColors.accent : AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onTap,
        onHover: (value) => setState(() => _hovered = value),
        onFocusChange: (value) => setState(() => _hovered = value),
        borderRadius: BorderRadius.circular(10),
        hoverColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${project.year} · ${project.source ?? l10n.privateWork}',
                        style: AppText.mono.copyWith(
                          fontSize: 13,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                    if (project.prState case final state?) ...[
                      const SizedBox(width: 8),
                      _PrBadge(state: state),
                      const SizedBox(width: 12),
                    ],
                    if (url != null)
                      Icon(
                        Icons.north_east_rounded,
                        size: 16,
                        color: _hovered ? AppColors.accent : AppColors.muted,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Text(
                project.name,
                style: AppText.mono.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.heading,
                ),
              ),
              const SizedBox(height: 14),
              Text(project.describe(l10n), style: AppText.body),
              const Spacer(),
              const SizedBox(height: 14),
              Text(
                project.tags.join(' · '),
                style: AppText.mono.copyWith(
                  fontSize: 13,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (url == null) return card(null);
    return Link(
      uri: Uri.parse(url),
      target: LinkTarget.blank,
      builder: (context, followLink) => card(followLink),
    );
  }
}

class _PrBadge extends StatelessWidget {
  const _PrBadge({required this.state});

  final PrState state;

  @override
  Widget build(BuildContext context) {
    final color = state == PrState.merged ? AppColors.accent : AppColors.amber;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(color: color.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        state.name,
        style: AppText.mono.copyWith(fontSize: 12, color: color),
      ),
    );
  }
}
