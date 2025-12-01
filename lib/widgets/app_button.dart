import 'package:flutter/material.dart';
import '../utils/styles.dart';
import '../utils/colors.dart';

/// Reusable app button widget
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsets? padding;
  final double? width;
  final IconData? icon;
  final bool fullWidth;

  const AppButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.backgroundColor,
    this.foregroundColor,
    this.padding,
    this.width,
    this.icon,
    this.fullWidth = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final btnColor = backgroundColor ??
        (isDark ? AppColors.darkPrimary : AppColors.lightPrimary);

    final textColor = foregroundColor ??
        (isOutlined
            ? btnColor
            : (isDark ? AppColors.darkBackground : AppColors.lightBackground));

    Widget buttonChild = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(textColor),
              strokeWidth: 2,
            ),
          )
        : (icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: textColor),
                  SizedBox(width: 8),
                  Text(label),
                ],
              )
            : Text(label));

    final buttonPadding =
        padding ?? EdgeInsets.symmetric(horizontal: 24, vertical: 12);

    if (isOutlined) {
      return SizedBox(
        width: fullWidth ? double.infinity : width,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: btnColor, width: 2),
            padding: buttonPadding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppStyles.radiusMedium),
            ),
          ),
          child: DefaultTextStyle(
            style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
            child: buttonChild,
          ),
        ),
      );
    }

    return SizedBox(
      width: fullWidth ? double.infinity : width,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          foregroundColor: textColor,
          padding: buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.radiusMedium),
          ),
          elevation: 4,
        ),
        child: DefaultTextStyle(
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
          child: buttonChild,
        ),
      ),
    );
  }
}
