# Google Play Data Safety — answers for Jathagam

These answers describe the app as shipped from this repository. Re-check them
before every release, especially if you change the ads configuration.

## Build without ads (default: `ENABLE_ADS` not set)

| Question | Answer |
| --- | --- |
| Does your app collect or share any of the required user data types? | **No** |
| Is all of the user data collected by your app encrypted in transit? | Not applicable — no data is transmitted |
| Do you provide a way for users to request that their data is deleted? | Not applicable — all data is stored only on the device; uninstalling or deleting a profile removes it |

Why:

* No account, login, analytics, crash reporting or remote config.
* Birth details (name, date, time, place) are stored in a local SQLite
  database in the app's private storage and never leave the device.
* Backups are JSON files the user creates and shares explicitly through the
  system share sheet (user-initiated, not "collection" under Play's policy).
* The diagnostic log is a local file; it is only shared if the user taps
  "Share log".
* No runtime permissions are requested.

> **Note on the Google Mobile Ads SDK.** The `google_mobile_ads` plugin is a
> compile-time dependency, so its library and the
> `com.google.android.gms.permission.AD_ID` permission are present in every
> build, but the SDK is never initialised and makes no requests unless the app
> is built with `--dart-define=ENABLE_ADS=true`. If you publish an ad-free
> build, either declare the AD_ID permission in the Play Console's
> "Advertising ID" form ("No, the app does not use the advertising ID"), or
> remove the permission with
> `<uses-permission android:name="com.google.android.gms.permission.AD_ID" tools:node="remove"/>`
> in `android/app/src/main/AndroidManifest.xml`.

## Build with ads (`--dart-define=ENABLE_ADS=true`)

The app itself still collects nothing, but the Google Mobile Ads SDK does.
Declare what Google documents for the SDK version you ship (see
<https://developers.google.com/admob/android/privacy/play-data-disclosure>).
At the time of writing that is:

| Data type | Collected | Shared | Purpose | Optional? |
| --- | --- | --- | --- | --- |
| Location → Approximate location (IP-derived) | Yes | Yes | Advertising, analytics, fraud prevention | No |
| App activity → App interactions | Yes | Yes | Advertising, analytics | No |
| App info and performance → Diagnostics | Yes | Yes | Analytics, fraud prevention | No |
| Device or other IDs → Advertising ID | Yes | Yes | Advertising, fraud prevention | No |

* Data is encrypted in transit: **Yes** (the SDK uses HTTPS).
* Consent: the UMP consent form is shown before any ad request
  (`AdsConsent.initialize`); users can change their choice in
  Settings → "Ad privacy choices" where required (GDPR regions).
* The app answers "Advertising ID used: Yes" in the Advertising ID form.

## Privacy policy

The in-app policy (Settings → Privacy policy) must also be published at a
public URL for the store listing. Its text lives in `lib/l10n/app_*.arb`
under the key `privacyBody`.
