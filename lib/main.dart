
import 'package:flutter/material.dart';
import 'screens/customer_home_screen.dart';
import 'screens/confirmation_screen.dart';
import 'screens/butcher_dashboard_screen.dart';

void main() {
  runApp(const ButcherQueueApp());
}

class ButcherQueueApp extends StatelessWidget {
  const ButcherQueueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eid Butcher Queue',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF13EC6D),
          primary: const Color(0xFF13EC6D),
          surface: const Color(0xFFF6F8F7),
          onSurface: const Color(0xFF2C3E34),
        ),
        fontFamily: 'Lexend',
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.w900),
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CustomerHomeScreen(),
        '/confirmation': (context) => const ConfirmationScreen(),
        '/dashboard': (context) => const ButcherDashboardScreen(),
      },
    );
  }
}
