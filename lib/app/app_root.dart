import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jathagam/app/app.dart';
import 'package:jathagam/app/splash.dart';
import 'package:jathagam/core/bootstrap.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Shows the animated splash while first-launch files are prepared in the
/// background, then mounts the real app.
class AppRoot extends StatefulWidget {
  const AppRoot({required this.prefs, super.key});

  final SharedPreferences prefs;

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  late Future<AppPaths> _paths = _prepare();
  bool _splashDone = false;

  Future<AppPaths> _prepare() async {
    try {
      return await prepareAppFiles();
    } catch (e, s) {
      AppLogger.instance?.error(e, s, 'prepareAppFiles');
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<AppPaths>(
    future: _paths,
    builder: (context, snap) {
      if (snap.hasData && _splashDone) {
        return ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(widget.prefs),
            appPathsProvider.overrideWithValue(snap.data!),
          ],
          child: const JathagamApp(),
        );
      }
      return SplashApp(
        prefs: widget.prefs,
        failed: snap.hasError,
        onRetry: () => setState(() => _paths = _prepare()),
        onFinished: () {
          if (mounted && !_splashDone) setState(() => _splashDone = true);
        },
      );
    },
  );
}
