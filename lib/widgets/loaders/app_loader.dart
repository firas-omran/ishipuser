import 'package:flutter/material.dart';

import '../../res/app_images.dart';

class AppLoader extends StatefulWidget {
  final child;
  final bool loading;

  AppLoader({required this.child, required this.loading});

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader> with TickerProviderStateMixin {
  AnimationController? _controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.loading)
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 200),
                tween: Tween<double>(begin: 0, end: 1),
                builder: (context, value, __) {
                  return Opacity(
                    opacity: value,
                    child: Container(
                      color: Colors.black26,
                      child: AnimatedBuilder(
                        animation: _controller!,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _controller?.value ?? 1,
                            child: child,
                          );
                        },
                        child: Center(
                            child: Image.asset(
                          AppImages.splashPng,
                          fit: BoxFit.cover,
                        )),
                      ),
                    ),
                  );
                }),
          )
      ],
    );
  }

  @override
  void dispose() {
    _controller?.stop();
    _controller?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _controller?.repeat(reverse: true, min: 0.6, max: 0.8);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(AppLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
  }
}
