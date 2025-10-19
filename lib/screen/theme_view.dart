import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemangment/provider/theme_provider.dart';

class ThemeChangeView extends StatelessWidget {
  const ThemeChangeView({super.key});

  @override
  Widget build(BuildContext context) {
    final themChanger = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Dark Theme Screen")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: RadioGroup<ThemeMode>(
          groupValue: themChanger.themeMode,
          onChanged: (ThemeMode? mode) {
            if (mode != null) themChanger.toggleTheme(mode);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Select Theme Mode",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              RadioListTile<ThemeMode>(
                title: const Text("Light Theme"),
                value: ThemeMode.light,
              ),
              RadioListTile<ThemeMode>(
                title: const Text("Dark Theme"),
                value: ThemeMode.dark,
              ),
              RadioListTile<ThemeMode>(
                title: const Text("System Theme"),
                value: ThemeMode.system,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
