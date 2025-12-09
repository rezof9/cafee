import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';   // <-- WAJIB DITAMBAHKAN

import 'firebase_options.dart';

// Pages
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';

// Providers
import 'providers/theme_provider.dart';
import 'providers/cart_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const CafeApp());
}

class CafeApp extends StatelessWidget {
  const CafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: "Cafe Flutter App",

            // GUNAKAN THEME MODE DARI PROVIDER
            themeMode: themeProvider.themeMode,

            // LIGHT THEME
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF6F4E37), // warna kopi
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              fontFamily: "Roboto",
            ),

            // DARK THEME
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF6F4E37),
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
              fontFamily: "Roboto",
            ),

            initialRoute: "/login",

            routes: {
              "/login": (context) => LoginPage(),
              "/register": (context) => RegisterPage(),
              "/home": (context) {
                final args =
                    ModalRoute.of(context)!.settings.arguments as String?;
                return HomePage(name: args ?? "Guest");
              },
            },
          );
        },
      ),
    );
  }
}
