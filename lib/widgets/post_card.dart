import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guevarra_mobprog/constants.dart';
import 'package:guevarra_mobprog/widgets/custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final String? imageUrl;
  final String? avatarImage;

  /// ENHANCEMENT 1 (Lab 4): makes the whole card clickable.
  final VoidCallback? onTap;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.imageUrl,
    this.avatarImage,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return InkWell(
      onTap: onTap,
      child: Card(
        margin: EdgeInsets.all(screenUtilSp),
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ProfileAvatar(
                    imagePath: avatarImage,
                    radius: ScreenUtil().setSp(15),
                  ),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              if (imageUrl != null && imageUrl!.isNotEmpty)
                PostImage(
                  imageUrl: imageUrl!,
                  height: ScreenUtil().setHeight(220),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ActionButton(
                    icon: Icons.thumb_up,
                    iconColor: fbPrimary,
                    label: (numOfLikes ?? 0).toString(),
                    onPressed: onTap ?? () {},
                  ),
                  ActionButton(
                    icon: Icons.comment,
                    iconColor: fbDarkPrimary,
                    label: 'Comment',
                    onPressed: onTap ?? () {},
                  ),
                  ActionButton(
                    icon: Icons.redo,
                    iconColor: fbDarkPrimary,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),
              Row(
                children: [
                  const CircleAvatar(
                    radius: 12,
                    backgroundColor: fbLightPrimary,
                    child: Icon(Icons.person, size: 14, color: Colors.white),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: ScreenUtil().setWidth(10)),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(
                          ScreenUtil().setSp(10),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable widget-based action button (like / comment / share).
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColor),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: fbDarkPrimary,
      ),
    );
  }
}

/// Network post image with loading spinner and error fallback.
class PostImage extends StatelessWidget {
  const PostImage({super.key, required this.imageUrl, required this.height});

  final String imageUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return SizedBox(
          height: height,
          child: const Center(child: CircularProgressIndicator()),
        );
      },
      errorBuilder: (context, error, stackTrace) => Container(
        height: height,
        width: double.infinity,
        color: Colors.grey[300],
        child: const Center(child: Icon(Icons.broken_image, size: 40)),
      ),
    );
  }
}

/// Avatar that shows an IMAGE (network url or asset path).
/// ENHANCEMENT 2 (Lab 4): if there is no image (empty/null) or it fails to load,
/// it falls back to a PERSON ICON (or a letter if [fallbackLetter] is given).
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.imagePath,
    required this.radius,
    this.fallbackLetter,
    this.fallbackIcon,
  });

  final String? imagePath;
  final double radius;
  final String? fallbackLetter;
  final IconData? fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final fallback = CircleAvatar(
      radius: radius,
      backgroundColor: fbLightPrimary,
      child: fallbackLetter != null
          ? CustomText(
              text: fallbackLetter!,
              fontSize: radius,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            )
          : Icon(fallbackIcon ?? Icons.person, size: radius * 1.2, color: Colors.white),
    );

    final path = imagePath;
    if (path == null || path.trim().isEmpty) return fallback;

    final size = radius * 2;
    final Widget image = path.startsWith('http')
        ? Image.network(
            path,
            width: size,
            height: size,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) =>
                progress == null ? child : fallback,
            errorBuilder: (context, error, stackTrace) => fallback,
          )
        : Image.asset(
            path,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => fallback,
          );

    return ClipOval(child: SizedBox(width: size, height: size, child: image));
  }
}
