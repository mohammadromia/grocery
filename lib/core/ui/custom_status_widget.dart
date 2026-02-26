import 'package:flutter/material.dart';
import 'package:test_rightware/core/style/colors.dart';
import 'package:test_rightware/core/style/text_style.dart';

class CustomStatusWidget extends StatelessWidget {
  const CustomStatusWidget(this.message, this.onRefresh, {super.key});
  final String message;
  final VoidCallback onRefresh;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(message, textAlign: TextAlign.center, style: titleStyle()),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: onRefresh,
          child: const Icon(Icons.refresh, size: 30, color: AppColors.black),
        ),
      ],
    );
  }
}
