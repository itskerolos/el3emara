import 'package:flutter/material.dart';
import 'package:el3emara/core/constants/app_assets.dart';

class Brand extends StatelessWidget {
  const Brand({
    super.key,
    required this.width,
  });

  final double width;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: SizedBox(
        width: width,
        height: width * 1.49,
        child: OverflowBox(
          minWidth: 0,
          maxWidth: double.infinity,
          minHeight: 0,
          maxHeight: double.infinity,
          child: Image.asset(
            AppAssets.logo,
            width: width / .41,
            height: width / .41,
            fit: BoxFit.contain,
            semanticLabel: 'العمارة، إدارة أسهل، جيرة أحسن',
          ),
        ),
      ),
    );
  }
}