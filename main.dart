
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kalkulasi/providers/insurance_calculator_provider.dart';
import 'package:kalkulasi/providers/interest_calculator_provider.dart';
import 'package:kalkulasi/providers/locale_provider.dart';
import 'package:kalkulasi/providers/refund_provider.dart';
import 'package:kalkulasi/providers/scanner_provider.dart';
import 'package:kalkulasi/providers/simulation_provider.dart';
import 'package:kalkulasi/providers/theme_provider.dart';
import 'package:kalkulasi/screens/splash_screen.dart'; // Import the splash screen
import 'package:provider/provider.dart';
import 'package:kalkulasi/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => LocaleProvider()),
        ChangeNotifierProvider(create: (context) => SimulationProvider()),
        ChangeNotifierProvider(create: (context) => InterestCalculatorProvider()),
        ChangeNotifierProvider(
            create: (context) => InsuranceCalculatorProvider()),
        ChangeNotifierProvider(create: (context) => ScannerProvider()),
        ChangeNotifierProvider(create: (context) => RefundProvider()),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, child) {
          const double inputBorderRadius = 12.0;

          final baseTextTheme = Theme.of(context).textTheme;
          final oswaldTextTheme = GoogleFonts.oswaldTextTheme(baseTextTheme).apply(bodyColor: const Color(0xFF1a1a1a), displayColor: const Color(0xFF1a1a1a));
          final latoTextTheme = GoogleFonts.latoTextTheme(baseTextTheme);

          final appTextTheme = latoTextTheme.copyWith(
            titleLarge: oswaldTextTheme.titleLarge,
            titleMedium: oswaldTextTheme.titleMedium,
            titleSmall: oswaldTextTheme.titleSmall,
            headlineLarge: oswaldTextTheme.headlineLarge,
            headlineMedium: oswaldTextTheme.headlineMedium,
            headlineSmall: oswaldTextTheme.headlineSmall,
          );

          final inputDecorationTheme = InputDecorationTheme(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(inputBorderRadius),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(inputBorderRadius),
              borderSide: BorderSide(color: Theme.of(context).dividerColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(inputBorderRadius),
              borderSide: BorderSide(color: themeProvider.seedColor, width: 2),
            ),
            filled: true,
          );

          final elevatedButtonTheme = ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(inputBorderRadius),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            ),
          );

          final outlinedButtonTheme = OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(inputBorderRadius),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            ),
          );

          final textButtonTheme = TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: themeProvider.seedColor,
            ),
          );

          final lightTheme = ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: themeProvider.seedColor,
              brightness: Brightness.light,
            ),
            textTheme: appTextTheme,
            appBarTheme: AppBarTheme(
              backgroundColor: themeProvider.seedColor,
              foregroundColor: Colors.white,
              elevation: 2,
              titleTextStyle: oswaldTextTheme.titleLarge?.copyWith(color: Colors.white)
            ),
            navigationBarTheme: NavigationBarThemeData(
              backgroundColor: Colors.white,
              indicatorColor: themeProvider.seedColor.withAlpha(51),
              labelTextStyle: WidgetStateProperty.all(
                latoTextTheme.bodySmall!.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
            inputDecorationTheme: inputDecorationTheme.copyWith(
              fillColor: Colors.grey[50],
            ),
            elevatedButtonTheme: elevatedButtonTheme,
            outlinedButtonTheme: outlinedButtonTheme,
            textButtonTheme: textButtonTheme,
            cardTheme: CardThemeData(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(inputBorderRadius),
                side: BorderSide(color: Colors.grey.shade300, width: 0.5),
              ),
              clipBehavior: Clip.antiAlias,
            ),
          );

          final darkTheme = ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: themeProvider.seedColor,
              brightness: Brightness.dark,
            ),
            textTheme: appTextTheme.apply(
              bodyColor: Colors.white,
              displayColor: Colors.white,
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.grey[900],
              foregroundColor: Colors.white,
              elevation: 2,
              titleTextStyle: oswaldTextTheme.titleLarge?.copyWith(color: Colors.white)
            ),
            navigationBarTheme: NavigationBarThemeData(
              indicatorColor: themeProvider.seedColor.withAlpha(77),
              labelTextStyle: WidgetStateProperty.all(
                latoTextTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                ),
              ),
            ),
            inputDecorationTheme: inputDecorationTheme.copyWith(
              fillColor: Colors.grey[800],
              labelStyle: const TextStyle(color: Colors.white70)
            ),
            elevatedButtonTheme: elevatedButtonTheme,
            outlinedButtonTheme: outlinedButtonTheme,
            textButtonTheme: textButtonTheme,
            cardTheme: CardThemeData(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(inputBorderRadius),
                side: BorderSide(color: Colors.grey.shade800, width: 0.5),
              ),
              clipBehavior: Clip.antiAlias,
            ),
          );

          return MaterialApp(
            title: 'Kalkulasi',
            themeMode: themeProvider.themeMode,
            theme: lightTheme,
            darkTheme: darkTheme,
            locale: localeProvider.locale,
            home: const SplashScreen(), // Set SplashScreen as the home
            debugShowCheckedModeBanner: false,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          );
        },
      ),
    );
  }
}
