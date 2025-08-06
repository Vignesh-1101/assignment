import 'package:flutter/material.dart';

class CommonBackground extends StatelessWidget {
  final bool lightbg;
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;

  const CommonBackground({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.lightbg = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background elements
        Container(color: Colors.black),
        Positioned(bottom: -80, left: -60, child: _blurredCircle()),
        Positioned(top: -100, right: -100, child: _blurredCircle()),

        // Scaffold with AppBar, body, etc.
        Scaffold(
          backgroundColor:
              lightbg
                  ? const Color.fromARGB(35, 180, 167, 167)
                  : Colors.transparent,
          appBar: appBar,
          body: body,
          bottomNavigationBar: bottomNavigationBar,
        ),
      ],
    );
  }

  Widget _blurredCircle() {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [Color(0xFFD02E76).withOpacity(.3), Color(0xFF000000)],
        ),
      ),
    );
  }
}
