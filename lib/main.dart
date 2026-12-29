import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDA5rtVCttCjedN4AYXHbf-CVjeA9yw4jo",
      authDomain: "campus-event-app-93935.firebaseapp.com",
      projectId: "campus-event-app-93935",
      storageBucket: "campus-event-app-93935.firebasestorage.app",
      messagingSenderId: "283429067345",
      appId: "1:283429067345:web:cc6eb94819fb2362c3b670"
    ),
  );
  runApp(const CampusEventApp());
}

class CampusEventApp extends StatelessWidget {
  const CampusEventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Events',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          // <-- Add this block here
          if (snapshot.hasError) {
            return const Scaffold(
              body: Center(
                child: Text('Unable to verify sign-in status. Please refresh.'),
              ),
            );
          }
          // <-- End of added block
          if (snapshot.hasData) {
            return const HomeScreen();
          }
          return const LoginScreen();
        },
      ),
    );
  }
}