import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/data/app_settings.dart';
import 'package:jathagam/core/design/theme.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class JathagamApp extends ConsumerStatefulWidget {
  const JathagamApp({super.key});

  @override
  ConsumerState<JathagamApp> createState() => _JathagamAppState();
}

class _JathagamAppState extends ConsumerState<JathagamApp> {
  late final GoRouter router = buildRouter(ref);

  @override
  void initState() {
    super.initState();
    // Warm the in-memory city index off the critical path.
    Future<void>.delayed(const Duration(seconds: 1), () {
      if (mounted) unawaited(ref.read(cityRepositoryProvider).warmUp());
    });
  }

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final tamil = settings.languageCode == 'ta';
    return MaterialApp.router(
      onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(brightness: Brightness.light, tamil: tamil),
      darkTheme: buildTheme(brightness: Brightness.dark, tamil: tamil),
      themeMode: switch (settings.themeMode) {
        AppThemeMode.system => ThemeMode.system,
        AppThemeMode.dark => ThemeMode.dark,
        AppThemeMode.light => ThemeMode.light,
      },
      locale: Locale(settings.languageCode),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      routerConfig: router,
      builder: (context, child) {
        // Cap text scaling at 1.3× so layouts never break.
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: mq.textScaler.clamp(maxScaleFactor: 1.3),
          ),
          child: child!,
        );
      },
    );
  }
}
