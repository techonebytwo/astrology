import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:jathagam/core/utils/app_logger.dart';
import 'package:material_ui/material_ui.dart';

/// Ads are compiled in but completely inert unless the app is built with
/// `--dart-define=ENABLE_ADS=true`.
const bool adsEnabled = bool.fromEnvironment('ENABLE_ADS');

const String _bannerIdAndroid = String.fromEnvironment('ADMOB_BANNER_ANDROID');
const String _bannerIdIos = String.fromEnvironment('ADMOB_BANNER_IOS');

/// Google's public test banner unit IDs (used in debug and when no real ID
/// is provided).
const String _testBannerAndroid = 'ca-app-pub-3940256099942544/9214589741';
const String _testBannerIos = 'ca-app-pub-3940256099942544/2435281174';

String get bannerUnitId {
  if (kDebugMode) {
    return Platform.isIOS ? _testBannerIos : _testBannerAndroid;
  }
  final real = Platform.isIOS ? _bannerIdIos : _bannerIdAndroid;
  if (real.isNotEmpty) return real;
  return Platform.isIOS ? _testBannerIos : _testBannerAndroid;
}

/// Gathers UMP consent, then initialises the Mobile Ads SDK. No ad request
/// is ever made before the UMP SDK reports that ads may be requested.
abstract final class AdsConsent {
  static final ValueNotifier<bool> ready = ValueNotifier(false);
  static bool _started = false;

  static Future<void> initialize() async {
    if (!adsEnabled || _started) return;
    _started = true;
    final completer = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () async {
        await ConsentForm.loadAndShowConsentFormIfRequired((error) async {
          if (error != null) {
            AppLogger.instance?.info('Consent form: ${error.message}');
          }
          await _startIfAllowed();
          if (!completer.isCompleted) completer.complete();
        });
      },
      (error) async {
        AppLogger.instance?.info('Consent update failed: ${error.message}');
        await _startIfAllowed();
        if (!completer.isCompleted) completer.complete();
      },
    );
    await completer.future;
  }

  static Future<void> _startIfAllowed() async {
    if (await ConsentInformation.instance.canRequestAds()) {
      await MobileAds.instance.initialize();
      ready.value = true;
    }
  }

  /// Whether the user must be offered a way to change consent (GDPR).
  static Future<bool> privacyOptionsRequired() async {
    if (!adsEnabled) return false;
    final status = await ConsentInformation.instance
        .getPrivacyOptionsRequirementStatus();
    return status == PrivacyOptionsRequirementStatus.required;
  }

  static Future<void> showPrivacyOptions() async {
    if (!adsEnabled) return;
    await ConsentForm.showPrivacyOptionsForm((error) {
      if (error != null) AppLogger.instance?.info(error.message);
    });
  }
}

/// A single adaptive banner. Renders nothing when ads are disabled or
/// consent does not allow requests.
class BannerAdSlot extends StatefulWidget {
  const BannerAdSlot({super.key});

  @override
  State<BannerAdSlot> createState() => _BannerAdSlotState();
}

class _BannerAdSlotState extends State<BannerAdSlot> {
  BannerAd? _ad;
  bool _loaded = false;
  int? _width;

  @override
  void initState() {
    super.initState();
    AdsConsent.ready.addListener(_onReady);
  }

  void _onReady() => unawaited(_maybeLoad());

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    unawaited(_maybeLoad());
  }

  Future<void> _maybeLoad() async {
    if (!adsEnabled || !AdsConsent.ready.value || !mounted) return;
    final width = MediaQuery.sizeOf(context).width.truncate();
    if (_width == width && _ad != null) return;
    _width = width;
    final size = await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width);
    if (size == null || !mounted) return;
    await _ad?.dispose();
    final ad = BannerAd(
      adUnitId: bannerUnitId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          unawaited(ad.dispose());
          if (mounted) setState(() => _loaded = false);
        },
      ),
    );
    _ad = ad;
    await ad.load();
  }

  @override
  void dispose() {
    AdsConsent.ready.removeListener(_onReady);
    unawaited(_ad?.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (!adsEnabled || !_loaded || ad == null) return const SizedBox.shrink();
    return SafeArea(
      top: false,
      child: SizedBox(
        width: ad.size.width.toDouble(),
        height: ad.size.height.toDouble(),
        child: AdWidget(ad: ad),
      ),
    );
  }
}
