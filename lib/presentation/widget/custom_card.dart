import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    this.borderRadius = 15.0,
    required this.child,
    this.onTap,
    this.padding,
    this.backgroundColor,
    this.borderColor,
    this.margin,
    this.borderWidth,
    this.gradient,
    this.elevation = 0,
  });

  final Widget child;
  final double borderRadius;
  final void Function()? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final Color? borderColor;
  final double elevation;
  final double? borderWidth;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: margin ?? EdgeInsets.zero,
      shadowColor: Colors.grey,
      elevation: elevation,
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        side: borderWidth == null
            ? BorderSide.none
            : BorderSide(
                width: borderWidth ?? 1,
                color: borderColor ?? Colors.grey,
              ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            padding: padding ?? EdgeInsets.zero,
            decoration: BoxDecoration(
              gradient: gradient,
              color: gradient == null ? backgroundColor : null,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
