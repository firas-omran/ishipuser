import 'package:flutter/cupertino.dart';

import '../../res/app_colors.dart';
import '../../res/app_images.dart';

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Center(
        child: Image.asset(
          AppImages.splashPng, // Path to your secondary splash image
          width: MediaQuery.of(context).size.width * 0.9,
          height:
              MediaQuery.of(context).size.height, // Adjust size as necessary
        ),
      ),
    );
  }
}
