import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guevarra_mobprog/widgets/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'outlined',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    this.backgroundColor,
    required this.onPressed,
  });

  final String buttonType, buttonName;
  final Color fontColor, outlineColor;
  final Color? backgroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));
    final label = CustomText(
      text: buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: fontColor,
    );

    if (buttonType.toLowerCase() == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: ScreenUtil().setHeight(10),
            horizontal: ScreenUtil().setWidth(30),
          ),
          shape: shape,
          side: BorderSide(color: outlineColor),
        ),
        child: label,
      );
    }
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        padding: EdgeInsets.symmetric(
          vertical: ScreenUtil().setHeight(10),
          horizontal: ScreenUtil().setWidth(30),
        ),
        shape: shape,
      ),
      child: label,
    );
  }
}
