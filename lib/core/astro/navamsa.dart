import 'package:jathagam/core/astro/constants.dart';

/// Navamsa (D9) rasi: floor(lon × 9 / 30) mod 12, counted from Mesham.
int navamsaRasiOf(double lon) => (norm360(lon) * 9 / 30).floor() % 12;
