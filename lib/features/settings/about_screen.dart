import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/app_logo.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/design/widgets/status_badge.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// App version, injected by CI via --dart-define=APP_VERSION, else pubspec's.
/// Public repository with the complete source (required by the AGPL).
const String sourceCodeUrl = 'https://github.com/techonebytwo/astrology';

const String appVersion = String.fromEnvironment(
  'APP_VERSION',
  defaultValue: '1.0.0',
);

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final muted = AppColors.of(context).textMuted;
    return PageScaffold(
      appBar: AppBar(title: Text(l.about)),
      body: ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          const Center(child: AppLogo(size: 96)),
          const SizedBox(height: Space.sm),
          Center(
            child: Text(l.appTitle, style: theme.textTheme.headlineMedium),
          ),
          Center(
            child: Text(l.version(appVersion), style: TextStyle(color: muted)),
          ),
          const SizedBox(height: Space.md),
          Text(l.aboutBody, style: theme.textTheme.bodyLarge),
          const SizedBox(height: Space.md),
          SectionHeader(l.creditsTitle),
          GlassCard(
            blur: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.creditSwissEph),
                const Divider(height: Space.lg),
                Text(l.creditGeoNames),
                const Divider(height: Space.lg),
                Text(l.creditFonts),
              ],
            ),
          ),
          const SizedBox(height: Space.md),
          ListTile(
            leading: const Icon(Icons.code),
            title: Text(l.sourceCode),
            subtitle: Text(l.sourceCodeBody(sourceCodeUrl)),
            onTap: () async {
              await Clipboard.setData(const ClipboardData(text: sourceCodeUrl));
              if (context.mounted) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(l.linkCopied)));
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: Text(l.licences),
            onTap: () => showLicensePage(
              context: context,
              applicationName: l.appTitle,
              applicationVersion: appVersion,
              applicationIcon: const AppLogo(size: 48),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.bug_report_outlined),
            title: Text(l.logs),
            onTap: () => context.push(Routes.logs),
          ),
          const SizedBox(height: Space.md),
          Text(
            l.disclaimer,
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}
