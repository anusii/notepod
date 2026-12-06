/// Colour related costants used throughout the app.
///
// Time-stamp: <Tuesday 2025-10-21 08:44:18 +1100 Graham Williams>
///
/// Copyright (C) 2023-2025, Software Innovation Institute
///
/// Licensed under the GNU General Public License, Version 3 (the "License");
///
/// License: https://opensource.org/license/gpl-3-0
//
// Time-stamp: <Wednesday 2023-11-01 08:26:39 +1100 Graham Williams>
//
// This program is free software: you can redistribute it and/or modify it under
// the terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
// FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU General Public License along with
// this program.  If not, see <https://opensource.org/license/gpl-3-0>.
///
/// Authors: Anushka Vidanage, Graham Williams, Jess Moore

library;

/// Colour contants for the app.

import 'package:material_ui/material_ui.dart';

// Ideally name constants by function.

// const darkGold = Color(0xFFBE830E);
const darkBlue = Color.fromARGB(255, 7, 87, 153);
// const brickRed = Color(0xFFD89E7A);
const lightGreen = Color.fromARGB(255, 120, 219, 137);
const darkGreen = Color.fromARGB(255, 64, 163, 81);
const lightBlue = Color(0xFF61B2CE);
// const exLightBlue = Color(0xFFD8ECF3);
const darkCopper = Color(0xFFBE4E0E);
const titleAsh = Color(0xFF30384D);
const backgroundWhite = Color(0xFFF5F6FC);
const lightGray = Color(0xFF8793B2);
const lighterGray = Color.fromARGB(255, 243, 243, 243);
//const bgOffWhite = Color(0xFFF2F4FC);
//const kTitleTextColor = Color(0xFF30384D);
//const warningRed = Colors.red;

const lightRed = Color.fromARGB(255, 255, 88, 77);
// const darkRed = Color.fromARGB(255, 139, 38, 30);

//const confirmGreen = Colors.green;

List<Color> defaultNotepodColors = const [
  darkBlue,
  darkGreen,
  darkCopper,
  titleAsh,
  lightBlue,
];

/// Foreground colours of action buttons in note view
/// pages.
/// Required for the simple action buttons created with
/// an icon inside a Ink().

class ButtonForegroundColor {
  /// Buttons on view pages
  static const Color view = backgroundWhite;

  /// Buttons on lists
  static const Color list = titleAsh;
}

/// Background colours of action buttons in note view
/// pages.
/// Required for the simple action buttons created with
/// an icon inside a Ink().

class ButtonBackgroundColor {
  /// Share button colour
  static const Color share = darkBlue;

  /// Back button colour
  static const Color back = lightGray;

  /// Edit button colour
  static const Color edit = lightGreen;

  /// Delete button colour
  static const Color delete = lightRed;

  /// Save button colour
  static const Color save = lightBlue;

  /// Default button colour - used for list item buttons
  static const Color def = Colors.grey;
}

// 20250529 JM: Additional settings commented below as options

// Light theme
ThemeData lightThemeData() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: darkGreen, // Colors.green,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: backgroundWhite,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkGreen,
      foregroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.white),
      actionsIconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w700,
        fontSize: 18,
        letterSpacing: -0.3,
      ),
    ),
    // iconTheme: IconThemeData(
    //   color: Colors.white,
    // ),
    // listTileTheme: ListTileThemeData(
    //   iconColor: Theme.of(context).colorScheme.primary,
    //   tileColor: surfaceTintLight,
    //   textColor: Theme.of(context).colorScheme.primary,
    // ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        // Label and icon use foreground colour
        foregroundColor: backgroundWhite,
        backgroundColor: ButtonBackgroundColor.def, // Colors.grey,
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    ),
    // textButtonTheme: TextButtonThemeData(
    //   style: TextButton.styleFrom(
    //     // Label and icon use foreground colour
    //     foregroundColor: Colors.black,
    //     textStyle: TextStyle(
    //       fontSize: 12,
    //     ),
    //   ),
    // ),
    // dividerTheme: DividerThemeData(
    //   color: titleAsh,
    // ),
    // textTheme: TextTheme(
    //   bodyMedium: TextStyle(
    //     color: Colors.black,
    //   ),
    // ),
    // Make Scrollbars() visible by default
    // before user starts scrolling in pages
    // where content exceeds container
    // jm 20250916: Known issue with scrollbarTheme not applying
    // in iOS https://github.com/flutter/flutter/issues/143926
    // thumbVisibility: true still required in Scrollbar() instances
    scrollbarTheme: ScrollbarThemeData(
      thumbVisibility: WidgetStateProperty.all(true),
    ),
  );
}

// Dark theme
ThemeData darkThemeData() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: Colors.grey[900],
    appBarTheme: const AppBarTheme(
      backgroundColor: darkGreen,
      foregroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.white),
      actionsIconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w700,
        fontSize: 18,
        letterSpacing: -0.3,
      ),
    ),
    // iconTheme: IconThemeData(
    //   color: Colors.black,
    // ),
    // listTileTheme: ListTileThemeData(
    //   iconColor: Theme.of(context).colorScheme.onPrimary,
    //   tileColor: surfaceTintLight,
    //   textColor: Theme.of(context).colorScheme.onPrimary,
    // ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        // Label and icon use foreground colour
        foregroundColor: backgroundWhite,
        backgroundColor: ButtonBackgroundColor.def, // Colors.grey,
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    ),
    // textButtonTheme: TextButtonThemeData(
    //   style: TextButton.styleFrom(
    //     // Label and icon use foreground colour
    //     foregroundColor: Colors.white,
    //     textStyle: TextStyle(
    //       fontSize: 12,
    //     ),
    //   ),
    // ),
    // dividerTheme: DividerThemeData(
    //   color: backgroundWhite,
    // ),
    // textTheme: TextTheme(
    //   bodyMedium: TextStyle(
    //     color: Colors.white,
    //   ),
    // ),
    // Make Scrollbars() visible by default
    // before user starts scrolling in pages
    // where content exceeds container
    // jm 20250916: Known issue with scrollbarTheme not applying
    // in iOS https://github.com/flutter/flutter/issues/143926
    // thumbVisibility: true still required in Scrollbar() instances
    scrollbarTheme: ScrollbarThemeData(
      thumbVisibility: WidgetStateProperty.all(true),
    ),
  );
}
