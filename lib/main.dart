import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'HomePage.dart';
import 'LoginPage.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://teovjsemfhiqmegwymoy.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRlb3Zqc2VtZmhpcW1lZ3d5bW95Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg4MTYzMjEsImV4cCI6MjA4NDM5MjMyMX0.GlDMB690t8jw3CcBlti8G-sFSHrPP16SGV0y9Ppjfec",
  );

  runApp( AuthApp());
}


class AuthApp extends StatelessWidget {
  const AuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final session = Supabase.instance.client.auth.currentSession;

    if (session != null) {
      return const HomePage();
    } else {
      return const LoginPage();
    }
  }
}


