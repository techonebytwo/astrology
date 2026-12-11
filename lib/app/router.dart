import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/core/astro/models/birth_data.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/features/home/home_screen.dart';
import 'package:jathagam/features/home/profiles_screen.dart';
import 'package:jathagam/features/jathagam/full_report_screen.dart';
import 'package:jathagam/features/jathagam/jathagam_screen.dart';
import 'package:jathagam/features/onboarding/onboarding_screen.dart';
import 'package:jathagam/features/porutham/porutham_screen.dart';
import 'package:jathagam/features/prasna/kp_screen.dart';
import 'package:jathagam/features/prasna/prasna_screen.dart';
import 'package:jathagam/features/profile_form/profile_form_screen.dart';
import 'package:jathagam/features/settings/about_screen.dart';
import 'package:jathagam/features/settings/logs_screen.dart';
import 'package:jathagam/features/settings/privacy_screen.dart';
import 'package:jathagam/features/settings/settings_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Route paths.
abstract final class Routes {
  static const home = '/';
  static const onboarding = '/onboarding';
  static const profiles = '/profiles';
  static const newProfile = '/profile/new';
  static String editProfile(int id) => '/profile/$id/edit';
  static String jathagam(int id) => '/jathagam/$id';
  static const viewJathagam = '/jathagam/view';
  static const fullReport = '/jathagam/full';
  static const prasna = '/prasna';
  static const kp = '/kp';
  static const porutham = '/porutham';
  static const settings = '/settings';
  static const about = '/settings/about';
  static const privacy = '/settings/privacy';
  static const logs = '/settings/logs';
}

/// Soft fade + slide-up transition (300 ms, easeOutCubic).
CustomTransitionPage<void> _page(GoRouterState state, Widget child) =>
    CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      reverseTransitionDuration: Motion.fast,
      transitionsBuilder: (context, animation, secondary, child) {
        if (Motion.reduced(context)) return child;
        final curved = CurvedAnimation(parent: animation, curve: Motion.curve);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );

GoRouter buildRouter(WidgetRef ref) => GoRouter(
  initialLocation: Routes.home,
  redirect: (context, state) {
    final done = ref.read(settingsProvider).onboardingDone;
    final atOnboarding = state.matchedLocation == Routes.onboarding;
    if (!done && !atOnboarding) return Routes.onboarding;
    if (done && atOnboarding) return Routes.home;
    return null;
  },
  routes: [
    GoRoute(
      path: Routes.home,
      pageBuilder: (c, s) => _page(s, const HomeScreen()),
    ),
    GoRoute(
      path: Routes.onboarding,
      pageBuilder: (c, s) => _page(s, const OnboardingScreen()),
    ),
    GoRoute(
      path: Routes.profiles,
      pageBuilder: (c, s) => _page(s, const ProfilesScreen()),
    ),
    GoRoute(
      path: Routes.newProfile,
      pageBuilder: (c, s) => _page(
        s,
        ProfileFormScreen(
          returnSelection: s.uri.queryParameters['pick'] == '1',
          returnUnsaved: s.uri.queryParameters['pick'] == 'temp',
          viewOnly: s.uri.queryParameters['mode'] == 'view',
        ),
      ),
    ),
    GoRoute(
      path: '/profile/:id/edit',
      pageBuilder: (c, s) => _page(
        s,
        ProfileFormScreen(profileId: int.tryParse(s.pathParameters['id']!)),
      ),
    ),
    GoRoute(
      path: Routes.viewJathagam,
      redirect: (c, s) => s.extra is BirthData ? null : Routes.home,
      pageBuilder: (c, s) =>
          _page(s, JathagamViewScreen(birth: s.extra! as BirthData)),
    ),
    GoRoute(
      path: Routes.fullReport,
      redirect: (c, s) => s.extra is BirthData ? null : Routes.home,
      pageBuilder: (c, s) =>
          _page(s, FullReportScreen(birth: s.extra! as BirthData)),
    ),
    GoRoute(
      path: Routes.prasna,
      pageBuilder: (c, s) => _page(s, const PrasnaScreen()),
    ),
    GoRoute(path: Routes.kp, pageBuilder: (c, s) => _page(s, const KpScreen())),
    GoRoute(
      path: '/jathagam/:id',
      pageBuilder: (c, s) => _page(
        s,
        JathagamScreen(profileId: int.parse(s.pathParameters['id']!)),
      ),
    ),
    GoRoute(
      path: Routes.porutham,
      pageBuilder: (c, s) => _page(s, const PoruthamScreen()),
    ),
    GoRoute(
      path: Routes.settings,
      pageBuilder: (c, s) => _page(s, const SettingsScreen()),
      routes: [
        GoRoute(
          path: 'about',
          pageBuilder: (c, s) => _page(s, const AboutScreen()),
        ),
        GoRoute(
          path: 'privacy',
          pageBuilder: (c, s) => _page(s, const PrivacyScreen()),
        ),
        GoRoute(
          path: 'logs',
          pageBuilder: (c, s) => _page(s, const LogsScreen()),
        ),
      ],
    ),
  ],
);
