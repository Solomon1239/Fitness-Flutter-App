import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:google_fonts/google_fonts.dart';

class AppText extends StatelessWidget {
  final String text;
  final bool isPrimaryFont;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final Gradient? gradient;
  final bool center;
  final int? maxLines;
  final double? strokeWidth;
  final Color? strokeColor;
  final double? height;
  final double? letterSpacing;

  const AppText(
    this.text, {
    super.key,
    this.isPrimaryFont = true,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.gradient,
    this.center = true,
    this.maxLines,
    this.strokeWidth,
    this.strokeColor,
    this.height,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: center ? Alignment.center : Alignment.centerLeft,
      children: [
        if (strokeWidth != null)
          Text(
            text,
            textAlign: center ? TextAlign.center : TextAlign.start,
            maxLines: maxLines ?? 10000,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: fontSize ?? 14.sp,
              fontWeight: fontWeight ?? FontWeight.w900,
              height: height,
              foreground:
                  Paint()
                    ..style = PaintingStyle.stroke
                    ..strokeWidth = strokeWidth ?? 0.sp
                    ..color = strokeColor ?? Colors.transparent,
              letterSpacing: letterSpacing,
            ),
          ),
        gradient != null
            ? ShaderMask(
              shaderCallback: (Rect bounds) {
                return gradient!.createShader(bounds);
              },
              child: Text(
                text,
                textAlign: center ? TextAlign.center : TextAlign.start,
                maxLines: maxLines ?? 10000,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: fontSize ?? 14.sp,
                  fontWeight: fontWeight ?? FontWeight.w900,
                  color: color ?? AppColors.white,
                  height: height,
                  letterSpacing: letterSpacing,
                ),
              ),
            )
            : Text(
              text,
              textAlign: center ? TextAlign.center : TextAlign.start,
              maxLines: maxLines ?? 10000,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: fontSize ?? 14.sp,
                fontWeight: fontWeight ?? FontWeight.w900,
                color: color ?? AppColors.white,
                height: height,
                letterSpacing: letterSpacing,
              ),
            ),
      ],
    );
  }
}
