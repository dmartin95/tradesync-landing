import 'package:flutter/material.dart';
import 'core/theme/landing_theme.dart';
import 'routes/landing_router.dart';

void main() {
  runApp(const TradeSyncLandingApp());
}

class TradeSyncLandingApp extends StatelessWidget {
  const TradeSyncLandingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TradeSync — Business Management for Contractors',
      theme: LandingTheme.theme,
      routerConfig: landingRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
