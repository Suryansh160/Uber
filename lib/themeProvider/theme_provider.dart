import 'package:flutter/material.dart';

class myThemes {
  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.grey.shade900,
    colorScheme: ColorScheme.dark(),
    brightness: Brightness.dark,
    primarySwatch: Colors.indigo,
  );

  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.light(),
    brightness: Brightness.light,
    primarySwatch: Colors.indigo,
  );
}
