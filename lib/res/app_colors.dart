import 'package:flutter/cupertino.dart';

class AppColors {
  // app
  static Color primaryColor = Color(0xFF0d5cb8);
  static Color secondaryColor = Color(0xFFC60E16);
  static Color backgroundDarkColor = Color(0xFF28292B);
  static Color backgroundGreyColor = Color(0xFFe5e5e5);
  static Color cardDarkColor = Color(0xFF32353A);
  static Color searchDarkColor = Color(0xFF545E67);

  static Color backgroundLightColor = Color(0xFFFFFFFF);
  static Color backgroundSplashColor = Color(0xffffffff);

  static Color greyColor = Color(0xFFCFCFCF);
  static Color blackColor = Color(0xFF444041);
  static Color whiteColor = Color(0xFFFFFFFF);
  static Color tralingAppBarColor = CupertinoColors.white;
  static Color middleAppBarColor = CupertinoColors.black;
  static Color buttonColor = Color(0xFF203451);

  static Map<String, Map<String, String>> statusMap = {
    "1": {"name": "new", "color": "#13f3bd"},
    "2": {"name": "pickup pending", "color": "#f34921"},
    "3": {"name": "picked up", "color": "#49f313"},
    "4": {"name": "on hand", "color": "#f99898"},
    "5": {"name": "ready to load", "color": "#bdf9bd"},
    "6": {"name": "loaded", "color": "#8f41f2"},
    "7": {"name": "shipped", "color": "#6666ff"},
    "8": {"name": "arrived", "color": "#a52a2a"},
    "9": {"name": "unloaded", "color": "#0ab212"},
    "10": {"name": "gated out", "color": "#999b9b"},
    "11": {"name": "archived", "color": "#6f03f8"},
    "12": {"name": "quickly saved", "color": "#f8f8f8"},
    "13": {"name": "cancelled", "color": "#4b0e0e"},
    "14": {"name": "released", "color": "#326830"},
  };
}
