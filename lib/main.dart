import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/theme.dart';
import 'providers/auth_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/collaborateur/home_screen.dart';
import 'screens/agent/scan_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthProvider())],
      child: const VizeApp(),
    ),
  );
}

class VizeApp extends StatelessWidget {
  const VizeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vize-It',
      debugShowCheckedModeBanner: false,
      theme: VizeTheme.darkTheme,
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/otp': (_) => const OtpScreen(),
        '/home': (_) => const CollaborateurHomeScreen(),
        '/agent-home': (_) => const AgentScanScreen(),
      },
    );
  }
}
