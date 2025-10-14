import 'package:flutter/material.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';

extension ColorExtension on String {
  Color get hexToColor {
    final buffer = StringBuffer();
    if (length == 6 || length == 7) buffer.write('ff');
    buffer.write(replaceFirst('#', '').replaceAll(RegExp(r'[()]'), ''));

    try {
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (e) {
      return AppColors.primary;
    }
  }
}

