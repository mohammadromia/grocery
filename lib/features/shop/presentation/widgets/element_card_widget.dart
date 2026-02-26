import 'package:flutter/material.dart';

class ElementCardWidget extends StatelessWidget {
  const ElementCardWidget({super.key, required this.icon, required this.widget, this.color});
  final IconData icon;
  final Widget widget;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      children: [
        Icon(icon, size: 18, color: color),
        widget,
      ],
    );
  }
}
