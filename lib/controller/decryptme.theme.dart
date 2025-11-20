
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

var kcolorSecheme = ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 40, 92, 135));
var kcolorSechemeDark = ColorScheme.fromSeed(
    seedColor: Color.fromARGB(255, 21, 143, 80), brightness: Brightness.dark);

ThemeData lightMode() {
return ThemeData(
      appBarTheme: AppBarTheme(
          foregroundColor: kcolorSecheme.copyWith().primaryContainer,
          backgroundColor: kcolorSecheme.copyWith().onPrimaryContainer
          ),
          colorScheme: kcolorSecheme,
          textTheme: TextTheme(
            bodyLarge: GoogleFonts.openSans(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          brightness: Brightness.light,
          
    
);
}

ThemeData darkMode() {
  return ThemeData(
    appBarTheme: AppBarTheme(
          foregroundColor: kcolorSechemeDark.copyWith().primaryContainer,
          backgroundColor: kcolorSechemeDark.copyWith().onPrimaryContainer
          ),
          colorScheme: kcolorSechemeDark,
          textTheme: TextTheme(
            bodyLarge: GoogleFonts.openSans(
              color: const Color.fromARGB(255, 255, 255, 255),
              fontSize: 18,
              fontWeight: FontWeight.normal,
            ),
            titleLarge: GoogleFonts.robotoSerif(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          brightness: Brightness.dark,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(                 
              backgroundColor: kcolorSechemeDark.onSecondaryContainer,
              foregroundColor: kcolorSechemeDark.onSecondary,                                                                               
            )
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              backgroundColor: kcolorSechemeDark.onSecondaryContainer,
              foregroundColor: kcolorSechemeDark.onSecondary,   
            )
          )
          
          
  );                 


} 