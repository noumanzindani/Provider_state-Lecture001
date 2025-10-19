import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemangment/dark_theme.dart';
import 'package:provider_statemangment/light_theme.dart';

// Providers
import 'package:provider_statemangment/provider/counter_provider.dart';
import 'package:provider_statemangment/provider/favorite_provider.dart';
import 'package:provider_statemangment/provider/multi_provider.dart';
import 'package:provider_statemangment/provider/my_counter_porvider.dart';
import 'package:provider_statemangment/provider/theme_provider.dart';
import 'package:provider_statemangment/screen/login_screen.dart';

// Screens
import 'package:provider_statemangment/screen/theme_view.dart';
import 'package:provider_statemangment/screen/valuelinser.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => MyCounterPorvider()),
        ChangeNotifierProvider(create: (_) => MultiProviders()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CounterProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ We use Consumer or Provider.of for reactivity
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Provider State Management",
           themeMode: themeProvider.themeMode,
          theme: lightTheme,   // ✅ custom light theme
          darkTheme: darkTheme, // ✅ custom dark theme          
          home:  LoginScreen(),
        );
      },
    );
  }
}
