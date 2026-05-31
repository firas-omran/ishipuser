import 'package:flutter/cupertino.dart';

import '../../res/styles.dart';

class traling extends StatelessWidget {
  final String? title;
  final void Function()? onPressed;

  const traling({
    Key? key,
    required this.title,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Text(title!, style: Styles.label2),
      onTap: () => onPressed!(),
    );
  }
}
