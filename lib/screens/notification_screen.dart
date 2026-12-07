import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guevarra_mobprog/data/posts_data.dart';
import 'package:guevarra_mobprog/screens/detail_screen.dart';
import 'package:guevarra_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<String> _actions = [
    'liked your post',
    'commented on your post',
    'shared your post',
  ];

  @override
  Widget build(BuildContext context) {
    // Notifications point to real posts, so tapping one opens that post's DetailScreen.
    final items = posts.take(12).toList();
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final p = items[index];
          return CustomInfo(
            name: p.userName,
            post: 'Posted: ${p.postContent}',
            description: _actions[index % _actions.length],
            date: p.date,
            // ENHANCEMENT 2: image avatar; person icon if there is no image
            avatarImage: p.avatarImage,
            onTap: () => openPost(context, p).then((_) {
              if (mounted) setState(() {});
            }),
          );
        },
      ),
    );
  }
}
