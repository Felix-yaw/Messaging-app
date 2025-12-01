import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    surface: const Color.fromARGB(255, 83, 77, 77), // ash for surfaces
    primary: const Color.fromARGB(255, 46, 40, 40), // dark ash primary
    secondary: Colors.grey.shade200, // light grey accent
    tertiary: Colors.white, // white for text/background
    inversePrimary: Colors.grey.shade900, // for contrast elements
  ),
);
