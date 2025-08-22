import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/values/app.colors.dart';

enum ButtonType { primary, secondary, outlined }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonType type;
  final bool isFullWidth;
  final bool isDisabled;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.isFullWidth = true,
    this.isDisabled = false,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    BorderSide? border;

    switch (type) {
      case ButtonType.primary:
        backgroundColor = isDisabled ? AppColors.border : AppColors.green3;
        textColor = AppColors.textLight;
        border = BorderSide.none;
        break;

      case ButtonType.secondary:
        backgroundColor = isDisabled ? AppColors.border : AppColors.secondary;
        textColor = AppColors.textPrimary;
        border = BorderSide.none;
        break;

      case ButtonType.outlined:
        backgroundColor = AppColors.transparent;
        textColor = isDisabled ? AppColors.border : AppColors.primary;
        border = BorderSide(
          color: isDisabled ? AppColors.border : AppColors.primary,
          width: 1.5,
        );
        break;
    }

    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: border,
          ),
          elevation: type == ButtonType.outlined ? 0 : 2,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 12.sp
          ),
        ),
      ),
    );
  }
}
