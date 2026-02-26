import 'package:flutter/material.dart';
import 'package:test_rightware/core/style/colors.dart';
import 'package:test_rightware/core/style/text_style.dart';

class StatusShopWidget extends StatelessWidget {
  const StatusShopWidget({super.key, required this.isOpen});
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 10,
      right: 10,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isOpen ? AppColors.green : AppColors.red,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(isOpen ? "Open" : "Closed", style: labelStyle(color: AppColors.white, isBold: true)),
      ),
    );
  }
}
