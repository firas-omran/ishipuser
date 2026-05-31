import 'package:flutter/material.dart';

import 'app_colors.dart';

class Styles {
  Styles._();

//TODO: DIFFERENT FONTS FOR DIFFERENT LANGUAGES
  // static void setFontFamily(bool isRTL) {
  //   _fontFamily = isRTL ? "Po" : "Poppins";
  // }

  //static String _fontFamily = "beINBlack"; //Frutiger
  static String _fontFamily = "beIN-Normal-Normal";

  static TextStyle get appBarTitle => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: AppColors.primaryColor,
      );

  static TextStyle get alertDialogTitle => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 18,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get label0 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: AppColors.whiteColor);

  static TextStyle get label1 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: AppColors.primaryColor);

  static TextStyle get label2 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w300,
      color: AppColors.whiteColor);

  static TextStyle get label88 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w300,
      height: 1.2,
      color: AppColors.tralingAppBarColor);

  static TextStyle get label3 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 20,
      fontWeight: FontWeight.w400,
      height: 1.2,
      color: AppColors.primaryColor);

  static TextStyle get label4 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w400,
      height: 1.2,
      color: AppColors.primaryColor);

  static TextStyle get label5 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 16,
      height: 1.2,
      color: AppColors.primaryColor,
      fontWeight: FontWeight.w100);

  static TextStyle get label6 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 14,
      height: 1.2,
      color: AppColors.primaryColor,
      fontWeight: FontWeight.w100);

  static TextStyle get label7 => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        height: 1.2,
        fontWeight: FontWeight.w400,
        color: AppColors.primaryColor,
      );

  static TextStyle get label8 => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 10,
        color: AppColors.primaryColor,
      );

  static TextStyle get errorStyle => TextStyle(
        fontFamily: _fontFamily,
        fontSize: 12,
        color: Colors.red,
      );

  static TextStyle get template => TextStyle(
        fontFamily: _fontFamily,
      );

  static TextStyle get normalLabel5 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 16,
      height: 1.2,
      color: AppColors.primaryColor,
      fontWeight: FontWeight.w100);

  static TextStyle get normalLabel1 => TextStyle(
      fontFamily: _fontFamily,
      fontSize: 24,
      fontWeight: FontWeight.w400,
      height: 1.2,
      color: AppColors.primaryColor);

  //dater
  static TextStyle get SFBold_30 => TextStyle(
      fontFamily: "SFProDisplay-Bold",
      fontSize: 30,
      height: 1.5,
      color: Colors.white);

  static TextStyle get SFRegular_20 => TextStyle(
      fontFamily: "SFProDisplay-Regular",
      fontSize: 20,
      height: 1.5,
      color: Colors.white);

  static TextStyle get SFSemibold_16 => TextStyle(
      fontFamily: "SFProDisplay-Semibold",
      fontSize: 20,
      height: 1.5,
      color: Colors.black87);
}
