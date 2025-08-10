import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ---------------- COLORS ----------------

Color primary() {
  return const Color.fromARGB(255, 63, 81, 243);
}

Color white() {
  return const Color.fromARGB(255, 255, 255, 255);
}

Color voiceMessage() {
  return const Color.fromARGB(255, 116, 73, 240);
}

Color bg() {
  return const Color.fromARGB(255, 73, 140, 240);
}

Gradient gradientPrimary() {
  return const LinearGradient(
    colors: [
      Color.fromARGB(155, 63, 81, 243),
      Color.fromARGB(255, 63, 81, 243),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

Color black() {
  return const Color.fromARGB(255, 0, 0, 0);
}

Color lightGrey() {
  return const Color.fromARGB(255, 250, 250, 250);
}

Color grey() {
  return const Color.fromARGB(255, 136, 136, 136);
}

Color darkGrey() {
  return const Color.fromARGB(255, 111, 111, 111);
}

// ---------------- TEXT STYLES ----------------

TextStyle name() {
  return GoogleFonts.poppins(
    fontWeight: FontWeight.w500,
    fontSize: 36,
    color: white(),
  );
}

TextStyle logo(double size) {
  return GoogleFonts.caveatBrush(
    fontWeight: FontWeight.w400,
    fontSize: size,
    color: primary(),
  );
}

TextStyle h1() {
  return GoogleFonts.poppins(
    fontWeight: FontWeight.w600,
    fontSize: 27,
    color: white(),
  );
}

TextStyle h2() {
  return GoogleFonts.getFont(
    'General Sans',
    fontWeight: FontWeight.w500,
    fontSize: 18,
    color: white(),
  );
}

TextStyle h3() {
  return GoogleFonts.poppins(
    fontWeight: FontWeight.w400,
    fontSize: 16,
    color: grey(),
  );
}

TextStyle h4() {
  return GoogleFonts.poppins(
    fontWeight: FontWeight.w400,
    fontSize: 15,
    color: darkGrey(),
  );
}

TextStyle h4Bold() {
  return GoogleFonts.poppins(
    fontWeight: FontWeight.w600,
    fontSize: 15,
    color: white(),
  );
}

TextStyle h5() {
  return GoogleFonts.poppins(
    fontWeight: FontWeight.w400,
    fontSize: 12,
    color: black(),
  );
}
