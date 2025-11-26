import 'package:flutter/material.dart';

class AppTheme {
  //==> 1- base colors
  static const primaryColor = Colors.teal;
  static final lightBackground = Colors.grey.shade50;
  static const darkBackground = Color(0xFF1E1E1E);

  //==> 2- text colors
  static const lightTextColor = Color(0xFF1C1C1C);
  static const darkTextColor = Colors.white70;

  // ==> 3- custom state colors
  static const selectedColorLight = Colors.teal;
  static const unselectedColorLight = Colors.grey;

  static const selectedColorDark = Colors.tealAccent;
  static const unselectedColorDark = Colors.grey;

  static ThemeData lightTheme(Locale locale) {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBackground,
      fontFamily: locale.languageCode == 'ar' ? 'ElMessiri' : 'NotoSans',
      //==> create a color schema
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.blueGrey,
        brightness: Brightness.light,
      ).copyWith(
        background: lightBackground,
        primary: selectedColorLight,
        secondary: unselectedColorLight,
      ),
      //==> global text color
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: lightTextColor),
        bodyMedium: TextStyle(color: lightTextColor),
      ),
      //==> icon default colors
      iconTheme: IconThemeData(color: unselectedColorLight),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: selectedColorLight,
        unselectedItemColor: unselectedColorLight,
        backgroundColor: lightBackground,
      ),
      //==> bottom navigation color
      tabBarTheme: TabBarThemeData(
        labelColor: selectedColorDark,
        unselectedLabelColor: unselectedColorDark,
        indicatorColor: selectedColorDark,
      ),


    );
  }

  //==> switch colors in dark
  static ThemeData darkTheme(Locale locale) {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      fontFamily: locale.languageCode == 'ar' ? 'ElMessiri' : 'NotoSans',
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.blueGrey,
        brightness: Brightness.dark,
      ).copyWith(
        background: darkBackground,
        primary: selectedColorDark,
        secondary: unselectedColorDark,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: darkTextColor),
        bodyMedium: TextStyle(color: darkTextColor),
      ),
      iconTheme: IconThemeData(color: unselectedColorDark),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: selectedColorDark,
        unselectedItemColor: unselectedColorDark,
        backgroundColor: darkBackground,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: selectedColorDark,
        unselectedLabelColor: unselectedColorDark,
        indicatorColor: selectedColorDark,
      ),

    );
  }
}
