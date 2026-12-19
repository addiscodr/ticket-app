import 'package:flutter/material.dart';
import 'package:ticket_app/core/res/styles/app_styles.dart';

class TextStyleFourth extends StatelessWidget {
  final bool? isColor;
  final TextAlign align;
  final String text;

  const TextStyleFourth({
    super.key,
    required this.text,
    this.align = TextAlign.start,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.start,
      style: isColor == null
          ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
          : AppStyles.headLineStyle4,
    );
  }
}
