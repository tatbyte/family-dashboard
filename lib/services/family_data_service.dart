// family_data_service.dart
// Asset-loading service that parses local family JSON into typed models.

import 'dart:convert';

import 'package:family_dashboard/models/family_data.dart';
import 'package:flutter/services.dart';

class FamilyDataService {
  const FamilyDataService({this.assetPath = defaultAssetPath, this.bundle});

  static const String defaultAssetPath = 'assets/data/family.sample.json';

  final String assetPath;
  final AssetBundle? bundle;

  Future<FamilyData> load() async {
    final String rawJson = await _assetBundle.loadString(assetPath);
    final Map<String, dynamic> decoded =
        jsonDecode(rawJson) as Map<String, dynamic>;
    return FamilyData.fromJson(decoded);
  }

  AssetBundle get _assetBundle => bundle ?? rootBundle;
}
