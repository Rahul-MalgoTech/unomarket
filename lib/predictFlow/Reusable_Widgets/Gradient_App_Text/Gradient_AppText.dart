import 'package:fantacy11/predictFlow/Reusable_Widgets/AppText_Theme/AppText_Theme.dart';
import 'package:flutter/material.dart';

class GradientAppText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight? fontWeight;

  const GradientAppText({
    super.key,
    required this.text,
    required this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: [0.0, 0.2174, 0.5403, 0.8528],
          colors: [
            Color(0xFFffa234),
            Color(0xFFff662d),
            Color(0xFFff4f2a),
            Color(0xFFff1f1b),
          ],
        ).createShader(bounds);
      },
      child: AppText(
        text,

          fontSize: fontSize,
          color: Colors.white,
          fontWeight: fontWeight ?? FontWeight.w300,

      ),
    );
  }
}
