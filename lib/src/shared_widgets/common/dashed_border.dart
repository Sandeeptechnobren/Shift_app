import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class DashedBorder extends StatelessWidget {
  const DashedBorder({
    super.key,
    required this.child,
    this.radius = const Radius.circular(0),
    this.color = Colors.black,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final Radius radius;
  final Color color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(radius: radius,
        color: color,
        padding: padding,
        dashPattern: const [4, 5, 6],),
    //  borderType: BorderType.RRect,

      child: child,
    );
  }
}
