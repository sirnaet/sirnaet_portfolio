import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const background = Color(0xFF07090F);
const surface = Color(0xFF10141F);
const border = Color(0xFF222A3D);
const green = Color(0xFF3DFFA2);
const violet = Color(0xFF8B5CF6);
const cyan = Color(0xFF22D3EE);
const muted = Color(0xFF9AA4BC);

TextStyle mono({double size = 14, Color color = Colors.white, FontWeight? weight}) =>
    GoogleFonts.jetBrainsMono(fontSize: size, color: color, fontWeight: weight);

ThemeData buildTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: background,
    colorScheme: base.colorScheme.copyWith(primary: green, secondary: violet),
    textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme),
  );
}
