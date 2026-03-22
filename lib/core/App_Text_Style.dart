import 'package:evently/core/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle{
  static TextStyle  Gray16 = TextStyle(
      color: AppColor.SecandaryLight ,
      fontWeight: FontWeight.w400,
      fontSize:16
  );
  static TextStyle Black20 = TextStyle(
  color: AppColor.MainTextLight,
  fontWeight: FontWeight.w600,
  fontSize: 20
  );
  static TextStyle Blue18 = TextStyle(
      color: AppColor.primaryLigth,
      fontWeight: FontWeight.w500,
      fontSize: 18
  );
  static TextStyle get headlineLarge =>
      GoogleFonts.poppins(fontSize: 24,fontWeight: FontWeight.bold);
  static TextStyle get LabrlMedium =>
      GoogleFonts.poppins(fontSize: 24,fontWeight: FontWeight.w600);
  static TextStyle get LabelMedium =>
      GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.w500);

  static TextStyle get headlineMedium =>
      GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.bold);
  static TextStyle get headlineSmall =>
      GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w600);

  static TextStyle get titleLarge =>
      GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.w500);
  static TextStyle get titleMedium =>
      GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w500);
  static TextStyle get titleSmall=>
      GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500);

  static TextStyle get bodyXLarge =>
      GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w600);
  static TextStyle get bodyLarge =>
      GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.normal);
  static TextStyle get bodyMedium =>
      GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.normal);
  static TextStyle get bodySmall =>
      GoogleFonts.poppins(fontSize: 12,fontWeight: FontWeight.normal);
  static TextStyle get labelSmall =>
      GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.normal);


}