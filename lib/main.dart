import 'package:flutter/material.dart';
import 'data/app_data.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const NadaRestaurantApp());
}

class NadaRestaurantApp extends StatefulWidget {
  const NadaRestaurantApp({super.key});

  @override
  State<NadaRestaurantApp> createState() => _NadaRestaurantAppState();
}

class _NadaRestaurantAppState extends State<NadaRestaurantApp> {
  final _appData = AppData();

  @override
  void initState() {
    super.initState();
    _appData.addListener(_onAppDataChanged);
  }

  void _onAppDataChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _appData.removeListener(_onAppDataChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مطعم ندى - Nada Restaurant Menu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _appData.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      builder: (context, child) {
        // Enforce Right-To-Left (RTL) layout for Arabic language app
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox(),
        );
      },
      home: const SplashScreen(),
    );
  }
}
