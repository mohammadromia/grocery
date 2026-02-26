import 'package:flutter/material.dart';
import 'package:test_rightware/core/style/colors.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key, this.color, this.hPadding});
  final Color? color;
  final double? hPadding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator.adaptive(valueColor: AlwaysStoppedAnimation(color ?? AppColors.primary)),
    );
  }
}
