// main.dart
// App entry point that boots the dark Family Dashboard with a configurable asset.

import 'package:family_dashboard/screens/dashboard_screen.dart';
import 'package:family_dashboard/services/family_data_service.dart';
import 'package:family_dashboard/theme/app_theme.dart';
import 'package:flutter/material.dart';

const String _familyJsonAssetPath = String.fromEnvironment(
  'FAMILY_JSON',
  defaultValue: FamilyDataService.defaultAssetPath,
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FamilyDashboardApp());
}

class FamilyDashboardApp extends StatelessWidget {
  const FamilyDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Family Dashboard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const DashboardScreen(assetPath: _familyJsonAssetPath),
    );
  }
}
