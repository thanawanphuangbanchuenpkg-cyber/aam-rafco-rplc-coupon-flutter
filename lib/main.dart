import 'package:flutter/material.dart';

import 'screens/coupon_flow_page.dart';
import 'theme/app_theme.dart';

void main() {
  AppColors.configureBrand(
    const String.fromEnvironment('COUPON_BRAND', defaultValue: 'aam'),
  );
  runApp(const AamFinancialApp());
}

class AamFinancialApp extends StatelessWidget {
  const AamFinancialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AAM Financial',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Noto Sans Thai',
        fontFamilyFallback: const ['Prompt', 'Roboto', 'Arial'],
        scaffoldBackgroundColor: AppColors.canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: AppColors.surface,
        ),
      ),
      home: const CouponFlowPage(),
    );
  }
}
