import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String txt;
  final int? maxline;
  final Color? color;
  final FontWeight? fontweighte;
  final double? fontsized;

  const CustomText({
    super.key,
    required this.txt,
    this.fontweighte,
    this.fontsized,
    this.maxline,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextStyle(
        color: color,
        fontSize: fontsized,
        fontWeight: fontweighte,
      ),
      maxLines: maxline,
    );
  }
}
