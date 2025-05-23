import 'package:flutter/material.dart';

class PageLayout extends StatelessWidget {
  final Widget child;
  final String? bgImage;
  final List<Color>? bgLinearColors;
  final Color? bgColor;

  PageLayout({
    Key? key,
    required this.child,
    this.bgImage,
    this.bgLinearColors,
    this.bgColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        image:
            bgImage != null
                ? DecorationImage(
                  image: AssetImage(bgImage!),
                  fit: BoxFit.cover,
                )
                : null,
        gradient:
            bgLinearColors != null
                ? LinearGradient(
                  colors: bgLinearColors!,
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
                : null,
      ),
      child: child,
    );
  }
}
