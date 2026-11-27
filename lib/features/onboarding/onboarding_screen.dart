import 'dart:async';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jathagam/app/router.dart';
import 'package:jathagam/core/design/colors.dart';
import 'package:jathagam/core/design/tokens.dart';
import 'package:jathagam/core/design/widgets/app_logo.dart';
import 'package:jathagam/core/design/widgets/glass_card.dart';
import 'package:jathagam/core/design/widgets/page_scaffold.dart';
import 'package:jathagam/core/providers.dart';
import 'package:jathagam/features/common/city_picker.dart';
import 'package:jathagam/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// First launch: three intro cards → language → default city. No login.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pages = PageController();
  int _index = 0;
  static const _count = 5;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _next() {
    if (_index < _count - 1) {
      _pages.nextPage(duration: Motion.medium, curve: Motion.curve);
    } else {
      unawaited(_finish());
    }
  }

  Future<void> _finish() async {
    await ref
        .read(settingsProvider.notifier)
        .update((s) => s.copyWith(onboardingDone: true));
    if (mounted) context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final intro = [
      (Icons.auto_awesome, l.onbTitle1, l.onbBody1),
      (Icons.favorite_outline, l.onbTitle2, l.onbBody2),
      (Icons.lock_outline, l.onbTitle3, l.onbBody3),
    ];
    return PageScaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: _finish, child: Text(l.skip)),
            ),
            Expanded(
              child: PageView(
                controller: _pages,
                onPageChanged: (i) => setState(() => _index = i),
                children: [
                  for (final (icon, title, body) in intro)
                    _IntroPage(icon: icon, title: title, body: body),
                  const _LanguagePage(),
                  const _CityPage(),
                ],
              ),
            ),
            _Dots(count: _count, index: _index),
            Padding(
              padding: const EdgeInsets.all(Space.md),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _next,
                  child: Text(_index == _count - 1 ? l.getStarted : l.next),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroPage extends StatelessWidget {
  const _IntroPage({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reduce = Motion.reduced(context);
    Widget content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const AppLogo(size: 120),
        const SizedBox(height: Space.xl),
        Icon(icon, color: theme.colorScheme.secondary, size: 28),
        const SizedBox(height: Space.sm),
        Text(
          title,
          style: theme.textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Space.sm),
        Text(
          body,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: AppColors.of(context).textMuted,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
    if (!reduce) {
      content = content
          .animate()
          .fadeIn(duration: Motion.slow)
          .slideY(begin: 0.05, end: 0);
    }
    return Padding(padding: const EdgeInsets.all(Space.lg), child: content);
  }
}

class _LanguagePage extends ConsumerWidget {
  const _LanguagePage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = ref.watch(settingsProvider.select((s) => s.languageCode));
    Widget option(String code, String label) => Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: GlassCard(
        onTap: () => ref
            .read(settingsProvider.notifier)
            .update((s) => s.copyWith(languageCode: code)),
        borderColor: lang == code
            ? Theme.of(context).colorScheme.primary
            : null,
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: Theme.of(context).textTheme.titleLarge),
            ),
            Icon(
              lang == code
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: Theme.of(context).colorScheme.primary,
            ),
          ],
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.chooseLanguage,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Space.lg),
          option('ta', l.tamil),
          option('en', l.english),
        ],
      ),
    );
  }
}

class _CityPage extends ConsumerWidget {
  const _CityPage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final place = ref.watch(settingsProvider.select((s) => s.defaultPlace));
    return Padding(
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.chooseCity,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Space.sm),
          Text(
            l.chooseCityBody,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: AppColors.of(context).textMuted),
          ),
          const SizedBox(height: Space.lg),
          GlassCard(
            onTap: () async {
              final p = await showCityPicker(context);
              if (p != null) {
                await ref
                    .read(settingsProvider.notifier)
                    .update((s) => s.copyWith(defaultPlace: p));
              }
            },
            child: Row(
              children: [
                Icon(Icons.place, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    place.label(tamil: context.isTamil),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const Icon(Icons.edit_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return ExcludeSemantics(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: Motion.fast,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == index ? 22 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: i == index ? primary : primary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(Radii.pill),
              ),
            ),
        ],
      ),
    );
  }
}
