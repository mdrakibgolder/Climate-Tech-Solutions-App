import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'screens/carbon_tracking_screen.dart';
import 'screens/esg_dashboard_screen.dart';
import 'screens/supply_chain_screen.dart';
import 'screens/energy_optimization_screen.dart';
import 'screens/reporting_screen.dart';
import 'providers/carbon_provider.dart';
import 'providers/esg_provider.dart';
import 'providers/supply_chain_provider.dart';
import 'providers/energy_provider.dart';

void main() {
  runApp(const ClimateTeRunnableChSolutionsApp());
}

class ClimateTeRunnableChSolutionsApp extends StatelessWidget {
  const ClimateTeRunnableChSolutionsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CarbonProvider()),
        ChangeNotifierProvider(create: (_) => ESGProvider()),
        ChangeNotifierProvider(create: (_) => SupplyChainProvider()),
        ChangeNotifierProvider(create: (_) => EnergyProvider()),
      ],
      child: MaterialApp(
        title: 'Climate Tech Solutions',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2E7D32),
            brightness: Brightness.light,
          ),
          textTheme: GoogleFonts.interTextTheme(),
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          appBarTheme: const AppBarTheme(
            centerTitle: false,
            elevation: 0,
          ),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2E7D32),
            brightness: Brightness.dark,
          ),
          textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        themeMode: ThemeMode.system,
        home: const HomeScreen(),
        routes: {
          '/carbon': (context) => const CarbonTrackingScreen(),
          '/esg': (context) => const ESGDashboardScreen(),
          '/supply-chain': (context) => const SupplyChainScreen(),
          '/energy': (context) => const EnergyOptimizationScreen(),
          '/reporting': (context) => const ReportingScreen(),
        },
      ),
    );
  }
}
