import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'home_screen.dart';

void main() {
  runApp(const ZoneApp());
}

class ZoneApp extends StatelessWidget {
  const ZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color marvelRed = Color(0xFFED1D24);
    const Color deepMarvelRed = Color(0xFF7A090D);

    return MaterialApp(
      title: 'Zone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: deepMarvelRed,
        colorScheme: ColorScheme.fromSeed(
          seedColor: marvelRed,
          brightness: Brightness.dark,
          primary: marvelRed,
          secondary: const Color(0xFFFF4D52),
          surface: const Color(0xFF990D12),
        ),
        fontFamily: 'Roboto',
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}