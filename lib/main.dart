import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:uber/screens/register_screen.dart';

import 'firebase_options.dart';
import 'screens/main_page.dart';
import 'themeProvider/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: ThemeMode.system,
      theme: myThemes.lightTheme,
      darkTheme: myThemes.darkTheme,
      debugShowCheckedModeBanner: false,
      home: registerScreen(),
    );
  }
}
