import 'dart:io';

import 'package:flutter/foundation.dart';

class AppConfigurations {
  static const String ApplicationName = 'Iship';

    static const String BaseUrl = 'http://207.244.249.184/api/en/';

  static get stagingOrDevelopment => kDebugMode;

  static bool isIos = Platform.isIOS;
  static bool isAndroid = Platform.isAndroid;
  static bool isMobile = isAndroid || isIos;

  static const Map<String, String> BaseHeaders = {
    "Accept": "*/*",
    "Content-Type": "application/x-www-form-urlencoded",
    "Connection": "keep-alive",
  };
}
