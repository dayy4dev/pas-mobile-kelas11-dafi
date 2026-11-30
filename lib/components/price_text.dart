import 'package:dafi_23/theme/app_theme.dart';
import 'package:dafi_23/utils/currency_formatter.dart';
import 'package:flutter/material.dart';

class PriceText extends StatelessWidget {
  final double price;
  final double fontSize;
  final Color color;

  const PriceText({
    super.key,
    required this.price,
    this.fontSize = 18,
    this.color = AppTheme.success,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      formatRupiah(price),
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}