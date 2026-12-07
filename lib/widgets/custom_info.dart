import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guevarra_mobprog/widgets/custom_text.dart';
import 'package:guevarra_mobprog/widgets/post_card.dart';

/// Formerly `NotificationWidget`. Used by the notification screen and the About tab.
class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date,
    this.avatarImage,
    this.leadingIcon,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String? date;
  final String? avatarImage; // image (network/asset); empty -> person icon
  final IconData? leadingIcon; // optional icon instead of an image (About tab)
  final VoidCallback? onTap; // makes it clickable like PostCard

  @override
  Widget build(BuildContext context) {
    final radius = ScreenUtil().setSp(18);
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            leadingIcon != null
                ? CircleAvatar(
                    radius: radius,
                    backgroundColor: const Color(0xFFFF8FC4),
                    child: Icon(leadingIcon, color: Colors.white),
                  )
                : ProfileAvatar(imagePath: avatarImage, radius: radius),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(18),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: post,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date != null)
                    CustomText(
                      text: date!,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
