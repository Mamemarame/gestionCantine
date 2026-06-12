import 'package:flutter/material.dart';
import 'screen/dashboard_screen.dart';
import 'screen/liste_screen.dart';
import 'screen/detail_screen.dart';
import 'screen/formulaire_screen.dart';
import 'screen/apropos_screen.dart';

void main() {
  runApp(const MyApp());
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_controller); // pour lier le tween au controller

    _controller.forward();

    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/dashboard');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('🏪🛒💰', style: TextStyle(fontSize: 60)),
              SizedBox(height: 20),
              Text(
                'Bienvenue !',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3D5A3E),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Gestion du Marché Dakar',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Marché Dakar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF3D5A3E),
        scaffoldBackgroundColor: Color(0xFFFDFAF4),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF3D5A3E),
          primary: Color(0xFF3D5A3E),
          secondary: Color(0xFFC9A96E),
          background: Color(0xFFFDFAF4),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF3D5A3E),
          foregroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFC9A96E),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF3D5A3E),
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: SplashScreen(),
      routes: {
        '/dashboard': (context) => DashboardScreen(),
        '/liste': (context) => ListeScreen(),
        '/detail': (context) => DetailScreen(),
        '/formulaire': (context) => FormulaireScreen(),
        '/apropos': (context) => AproposScreen(),
      },
    );
  }
}
