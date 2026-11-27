import 'package:jathagam/core/ads/ads.dart';
import 'package:jathagam/core/design/widgets/cosmic_background.dart';
import 'package:material_ui/material_ui.dart';

/// Standard screen frame: cosmic background, transparent scaffold and an
/// optional bottom banner ad (only on screens allowed to show ads).
class PageScaffold extends StatelessWidget {
  const PageScaffold({
    required this.body,
    super.key,
    this.appBar,
    this.showBannerAd = false,
    this.floatingActionButton,
    this.bottom,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final bool showBannerAd;
  final Widget? floatingActionButton;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) => CosmicBackground(
    child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: appBar,
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar:
          bottom ?? (showBannerAd ? const BannerAdSlot() : null),
    ),
  );
}
