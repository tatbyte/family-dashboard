// family_data_service_test.dart
// Verifies sample loading and explicit asset-path overrides.

import 'dart:convert';

import 'package:family_dashboard/services/family_data_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const String sampleJson = '''
{
  "adults": [{"name": "Sample Adult", "role": "Husband", "dob": "1988-03-14"}],
  "events": [],
  "children": []
}
''';

  const String privateJson = '''
{
  "adults": [{"name": "Private Adult", "role": "Wife", "dob": "1991-11-08"}],
  "events": [],
  "children": []
}
''';

  group('FamilyDataService', () {
    test('loads the default sample asset', () async {
      final FamilyDataService service = FamilyDataService(
        bundle: _FakeAssetBundle({
          FamilyDataService.defaultAssetPath: sampleJson,
        }),
      );

      final data = await service.load();

      expect(data.adults.single.name, 'Sample Adult');
    });

    test('loads a custom asset path when explicitly selected', () async {
      final FamilyDataService service = FamilyDataService(
        assetPath: 'assets/data/family.private.json',
        bundle: _FakeAssetBundle({
          FamilyDataService.defaultAssetPath: sampleJson,
          'assets/data/family.private.json': privateJson,
        }),
      );

      final data = await service.load();

      expect(data.adults.single.name, 'Private Adult');
    });

    test('surfaces missing asset failures for invalid overrides', () async {
      final FamilyDataService service = FamilyDataService(
        assetPath: 'assets/data/family.private.json',
        bundle: _FakeAssetBundle({
          FamilyDataService.defaultAssetPath: sampleJson,
        }),
      );

      expect(service.load(), throwsException);
    });

    test('keeps invalid child dob values from crashing the load', () async {
      const String invalidChildJson = '''
{
  "adults": [],
  "events": [],
  "children": [{"name": "Child 1", "dob": "not-a-date"}]
}
''';

      final FamilyDataService service = FamilyDataService(
        bundle: _FakeAssetBundle({
          FamilyDataService.defaultAssetPath: invalidChildJson,
        }),
      );

      final data = await service.load();

      expect(data.children.single.name, 'Child 1');
      expect(data.children.single.dateOfBirth, isNull);
    });
  });
}

class _FakeAssetBundle extends CachingAssetBundle {
  _FakeAssetBundle(this.assets);

  final Map<String, String> assets;

  @override
  Future<ByteData> load(String key) async {
    final String? asset = assets[key];
    if (asset == null) {
      throw Exception('Unable to load asset: $key');
    }

    final Uint8List bytes = Uint8List.fromList(utf8.encode(asset));
    return ByteData.sublistView(bytes);
  }
}
