import 'package:event_management_app/providers/auth_provider.dart';
import 'package:event_management_app/screens/profile_screen.dart';
import 'package:event_management_app/screens/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main()async{
  
  await Supabase.initialize(
  url: 'YOUR_SUPABASE_URL',
  anonKey: 'YOUR_SUPABASE_ANON_KEY',
);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: 'College Events',
        routes: {
          '/register': (_) => const RegisterScreen(),
          '/profile': (_) => const ProfileScreen(),
        },
        initialRoute: '/register',
      ),
    );
  }
}