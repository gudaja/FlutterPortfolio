import 'package:portfolio/l10n/app_localizations.dart';

typedef Localized = String Function(AppLocalizations l10n);

class StackItem {
  const StackItem({required this.name, required this.describe, this.since});

  final String name;
  final Localized describe;

  /// Year you started using it. When every item has it, the stack table
  /// shows a "since" column.
  final int? since;
}

enum PrState { merged, open }

class Project {
  const Project({
    required this.name,
    required this.year,
    required this.tags,
    required this.describe,
    this.url,
    this.source,
    this.prState,
  });

  final String name;
  final int year;
  final List<String> tags;
  final Localized describe;
  final String? url;

  /// Where the work lives, e.g. `AlexxIT/go2rtc #1716`. Null for private,
  /// commercial work.
  final String? source;

  /// Set for pull requests to other projects.
  final PrState? prState;
}

abstract final class PortfolioData {
  static const String fullName = 'Łukasz Górkiewicz';
  static const String email = 'lukasz.g150@gmail.com';
  static const String githubUser = 'gudaja';
  static const String githubUrl = 'https://github.com/gudaja';
  static const String linkedInUrl =
      'https://www.linkedin.com/in/lukasz-gorkiewicz-82336991/';
  static const String location = 'Kraków, PL';
  static const String sinumDriveUrl =
      'https://drive.google.com/drive/folders/1axbcaqvwsbXVl5adOqbtfM86xot1DPBG?usp=drive_link';

  /// Shown as `$ uptime` in the hero terminal when set.
  static const int? yearsOfExperience = null;

  static const List<String> statusStack = [
    'flutter',
    'go',
    'cpp',
    'linux',
    'embedded',
    'webrtc',
  ];

  static final List<StackItem> stack = [
    StackItem(name: 'flutter/', describe: (l) => l.stackFlutter),
    StackItem(name: 'cpp/', describe: (l) => l.stackCpp),
    StackItem(name: 'go/', describe: (l) => l.stackGo),
    StackItem(name: 'video/', describe: (l) => l.stackVideo),
    StackItem(name: 'linux/', describe: (l) => l.stackLinux),
    StackItem(name: 'embedded/', describe: (l) => l.stackEmbedded),
  ];

  static final List<Project> projects = [
    Project(
      name: 'Live video: WebRTC + RTSP',
      year: 2025,
      tags: ['flutter', 'webrtc', 'rtsp', 'stomp'],
      describe: (l) => l.projectVideo,
    ),
    Project(
      name: 'Multi-source streams',
      year: 2026,
      tags: ['go', 'rtsp', 'api'],
      describe: (l) => l.projectGo2rtcMultiSource,
      url: 'https://github.com/AlexxIT/go2rtc/pull/2179',
      source: 'AlexxIT/go2rtc #2179',
      prState: PrState.open,
    ),
    Project(
      name: 'RTSP snapshot fix',
      year: 2025,
      tags: ['go', 'rtsp'],
      describe: (l) => l.projectGo2rtcSnapshot,
      url: 'https://github.com/AlexxIT/go2rtc/pull/1716',
      source: 'AlexxIT/go2rtc #1716',
      prState: PrState.merged,
    ),
    Project(
      name: 'Side menu fix',
      year: 2022,
      tags: ['flutter', 'dart'],
      describe: (l) => l.projectEasySidemenu,
      url: 'https://github.com/Jamalianpour/easy_sidemenu/pull/15',
      source: 'Jamalianpour/easy_sidemenu #15',
      prState: PrState.merged,
    ),
  ];
}
