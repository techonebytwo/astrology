import 'dart:convert';

import 'package:flutter/services.dart';

/// Bundled, structured prediction/explanation content.
class AstroContent {
  AstroContent({
    required this.lagna,
    required this.rasi,
    required this.nakshatra,
    required this.yogam,
    required this.porutham,
    required this.planetInHouse,
  });

  /// 12 entries: {title, text, reviewed}
  final List<Map<String, dynamic>> lagna;

  /// 12 entries: {title, text, reviewed}
  final List<Map<String, dynamic>> rasi;

  /// 27 entries: {title, text, padam: [4], reviewed}
  final List<Map<String, dynamic>> nakshatra;

  /// {items: {id: {name, text, reviewed}}, reasons: {code: text}}
  final Map<String, dynamic> yogam;

  /// {kinds: {kind: {name, about, reasons: {...}}}, terms: {...}}
  final Map<String, dynamic> porutham;

  /// planet → 12 texts
  final Map<String, dynamic> planetInHouse;

  String yogamName(String id) =>
      ((yogam['items'] as Map)[id] as Map?)?['name'] as String? ?? id;

  String yogamText(String id) =>
      ((yogam['items'] as Map)[id] as Map?)?['text'] as String? ?? '';

  bool yogamReviewed(String id) =>
      ((yogam['items'] as Map)[id] as Map?)?['reviewed'] as bool? ?? false;

  String reason(String code) =>
      (yogam['reasons'] as Map)[code] as String? ?? code;

  Map<String, dynamic> poruthamKind(String kind) =>
      Map<String, dynamic>.from((porutham['kinds'] as Map)[kind] as Map);

  String term(String group, String key) =>
      ((porutham['terms'] as Map)[group] as Map?)?[key] as String? ?? key;

  /// Fills `{name}` placeholders.
  static String fill(String template, Map<String, Object> params) {
    var out = template;
    params.forEach((k, v) => out = out.replaceAll('{$k}', '$v'));
    return out;
  }
}

/// Loads content JSON for a language from `assets/content/{lang}/`.
class ContentRepository {
  ContentRepository(this._bundle);

  final AssetBundle _bundle;
  final Map<String, AstroContent> _cache = {};

  Future<AstroContent> load(String lang) async {
    final cached = _cache[lang];
    if (cached != null) return cached;
    Future<dynamic> read(String name) async =>
        jsonDecode(await _bundle.loadString('assets/content/$lang/$name'));
    List<Map<String, dynamic>> list(dynamic v) => [
      for (final e in (v as Map)['entries'] as List)
        Map<String, dynamic>.from(e as Map),
    ];
    final result = AstroContent(
      lagna: list(await read('lagna_palan.json')),
      rasi: list(await read('rasi_palan.json')),
      nakshatra: list(await read('nakshatra_palan.json')),
      yogam: Map<String, dynamic>.from(await read('yogam.json') as Map),
      porutham: Map<String, dynamic>.from(
        await read('porutham_explanations.json') as Map,
      ),
      planetInHouse: Map<String, dynamic>.from(
        (await read('planet_in_house.json') as Map)['planets'] as Map,
      ),
    );
    return _cache[lang] = result;
  }
}
