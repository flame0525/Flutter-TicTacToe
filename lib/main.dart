import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/tic_tac_toe_screen.dart';

void main() => runApp(
  MaterialApp(
    theme: ThemeData(
      textTheme: GoogleFonts.baloo2TextTheme(),
      appBarTheme: AppBarTheme(
        titleTextStyle: GoogleFonts.baloo2(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    home: const TicTacToe(),
  ),
);