# R8 rules for Jathagam.
#
# sweph (Swiss Ephemeris) and drift/sqlite3 are reached through dart:ffi, not
# JNI, so their native .so files need no Java keep rules; we only make sure
# R8 never strips the native-library loader classes used by Flutter plugins.
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.** { *; }

# sqlite3 / drift native library bundling (sqlite3_flutter_libs fallback).
-keep class eu.simonbinder.** { *; }

# Google Mobile Ads ships consumer rules; keep the UMP SDK entry points used
# through method channels.
-keep class com.google.android.ump.** { *; }
-keep class io.flutter.plugins.googlemobileads.** { *; }

# Play Core (deferred components) is not used.
-dontwarn com.google.android.play.core.**
