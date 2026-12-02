import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    required this.onPressed,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isOutlined = buttonType.toLowerCase() == 'outlined';
    final padding = EdgeInsets.symmetric(
      vertical: ScreenUtil().setHeight(8),
      horizontal: ScreenUtil().setWidth(18),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
    );
    final text = CustomText(
      text: buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: fontColor,
    );

    if (isOutlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: outlineColor),
        ),
        child: text,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(padding: padding, shape: shape),
      child: text,
    );
  }
}
