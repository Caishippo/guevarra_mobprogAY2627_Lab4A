import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guevarra_mobprog/constants.dart';
import 'package:guevarra_mobprog/models/post.dart';
import 'package:guevarra_mobprog/widgets/custom_text.dart';
import 'package:guevarra_mobprog/widgets/post_card.dart';

/// Opens the DetailScreen for a post (used by PostCard and the notifications).
Future<void> openPost(BuildContext context, Post post) {
  return Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => DetailScreen(post: post)),
  );
}

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.post});

  final Post post;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // ENHANCEMENT 3: number of likes increments every time the like button is clicked.
  // The Post object is shared, so the newsfeed shows the new count when you go back.
  void _like() {
    setState(() {
      widget.post.numOfLikes++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: fbPrimary),
        title: CustomText(
          text: post.userName,
          fontSize: ScreenUtil().setSp(20),
          color: fbPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (post.hasImage)
              PostImage(
                imageUrl: post.imageUrl!,
                height: ScreenUtil().setHeight(300),
              ),
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setSp(15)),
              child: Row(
                children: [
                  ProfileAvatar(
                    imagePath: post.avatarImage,
                    radius: ScreenUtil().setSp(20),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: post.userName,
                        fontSize: ScreenUtil().setSp(16),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: post.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(14),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(15)),
              child: CustomText(
                text: post.postContent,
                fontSize: ScreenUtil().setSp(15),
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(15)),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ActionButton(
                  icon: Icons.thumb_up,
                  iconColor: fbPrimary,
                  label: post.numOfLikes.toString(),
                  onPressed: _like,
                ),
                ActionButton(
                  icon: Icons.comment,
                  iconColor: fbDarkPrimary,
                  label: 'Comment',
                  onPressed: () {},
                ),
                ActionButton(
                  icon: Icons.redo,
                  iconColor: fbDarkPrimary,
                  label: 'Share',
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
