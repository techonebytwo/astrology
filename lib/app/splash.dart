import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/data/settings_repository.dart';
import 'package:jathagam/core/design/theme.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/app_logo.dart';
import 'package:jathagam/core/design/widgets/cosmic_background.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Standalone splash (≤ 1.5 s): lotus petals unfold around the star.
class SplashApp extends StatelessWidget {
  const SplashApp({
    required this.prefs,
    required this.onFinished,
    required this.failed,
    required this.onRetry,
    super.key,
  });

  final SharedPreferences prefs;
  final VoidCallback onFinished;
  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final settings = SettingsRepository(prefs).load();
    final tamil = settings.languageCode == 'ta';
    final mode = switch (settings.themeMode) {
      AppThemeMode.system => ThemeMode.system,
      AppThemeMode.dark => ThemeMode.dark,
      AppThemeMode.light => ThemeMode.light,
    };
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(brightness: Brightness.light, tamil: tamil),
      darkTheme: buildTheme(brightness: Brightness.dark, tamil: tamil),
      themeMode: mode,
      locale: Locale(settings.languageCode),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: _Splash(onFinished: onFinished, failed: failed, onRetry: onRetry),
    );
  }
}

class _Splash extends StatefulWidget {
  const _Splash({
    required this.onFinished,
    required this.failed,
    required this.onRetry,
  });

  final VoidCallback onFinished;
  final bool failed;
  final VoidCallback onRetry;

  @override
  State<_Splash> createState() => _SplashState();
}

class _SplashState extends State<_Splash> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200),
      )..addStatusListener((s) {
        if (s == AnimationStatus.completed) widget.onFinished();
      });

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _c.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) => widget.onFinished());
    } else if (!_c.isAnimating && _c.value == 0) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      body: CosmicBackground(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder(
                animation: _c,
                builder: (context, _) => AppLogo(
                  size: 128,
                  progress: Curves.easeOutCubic.transform(_c.value),
                ),
              ),
              const SizedBox(height: Space.lg),
              FadeTransition(
                opacity: CurvedAnimation(
                  parent: _c,
                  curve: const Interval(0.5, 1, curve: Curves.easeOut),
                ),
                child: Text(
                  l.appTitle,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              if (widget.failed) ...[
                const SizedBox(height: Space.lg),
                Text(l.errorTitle, style: theme.textTheme.bodyMedium),
                TextButton(onPressed: widget.onRetry, child: Text(l.retry)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
