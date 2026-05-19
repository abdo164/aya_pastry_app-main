import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/signup_view.dart';
import 'screens/home.dart';
import 'screens/settings.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/CartPage.dart';
import 'screens/mobile_admin.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://pqjpomrgvbzhjylpjies.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBxanBvbXJndmJ6aGp5bHBqaWVzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQ0Njk1NDUsImV4cCI6MjA5MDA0NTU0NX0.a1tPJkRbgmJMh-cUfDpDKKaW01yF1SDW1L0o7m2yUZM",
  );
  final session = Supabase.instance.client.auth.currentSession;
  final email = session?.user.email?.toLowerCase();
  final bool isAdmin =
      email == 'hassan@gmail.com' || email == 'ammar@gmail.com';
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: MyApp(isLoggedIn: session != null, isAdmin: isAdmin),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isLoggedIn, this.isAdmin = false});

  final bool isLoggedIn;
  final bool isAdmin;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aya Pastry App',
      theme: ThemeData(
        fontFamily: 'Poppins',
        primaryColor: const Color(0xFF001A4D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4AF37),
          primary: const Color(0xFF001A4D),
        ),
        useMaterial3: true,
      ),
      home: isLoggedIn
          ? (isAdmin ? const MobileAdminScreen() : const HomeScreen())
          : const SignupView(),
      // إضافة الـ Routes لتسهيل التنقل والرجوع من الهوم للوجن عند الخروج
      routes: {
        '/signup': (context) => const SignupView(),
        '/home': (context) => const HomeScreen(),
        '/cart': (context) => const CartPage(),
      },
    );
  }
}
