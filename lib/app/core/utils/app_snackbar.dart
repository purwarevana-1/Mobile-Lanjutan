import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../theme/app_colors.dart';

abstract final class AppSnackbar {
  static void success(String message, {String title = 'Berhasil'}) =>
      _show(title, message, AppColors.success, Colors.white, Icons.check_circle_outline);

  static void warning(String message, {String title = 'Perhatian'}) =>
      _show(title, message, AppColors.warning, const Color(0xFF2B1B00), Icons.warning_amber_rounded);

  static void error(String message, {String title = 'Gagal'}) =>
      _show(title, message, AppColors.danger, Colors.white, Icons.error_outline);

  static void info(String message, {String title = 'Info'}) =>
      _show(title, message, AppColors.accent, Colors.white, Icons.info_outline);

  static void _show(String title, String message, Color bg, Color fg, IconData icon) {
    try {
      if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
      Get.snackbar(
        title,
        message,
        icon: Icon(icon, color: fg),
        backgroundColor: bg,
        colorText: fg,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
        animationDuration: const Duration(milliseconds: 300),
      );
    } catch (_) {
    }
  }
}
