import 'package:material_ui/material_ui.dart';
import 'package:guevarra_mobprog/data/posts_data.dart';
import 'package:guevarra_mobprog/screens/detail_screen.dart';
import 'package:guevarra_mobprog/widgets/post_card.dart';

class NewsfeedScreen extends StatefulWidget {
  const NewsfeedScreen({super.key});

  @override
  State<NewsfeedScreen> createState() => _NewsfeedScreenState();
}

class _NewsfeedScreenState extends State<NewsfeedScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length, // 20 posts
      itemBuilder: (context, i) {
        final p = posts[i];
        return PostCard(
          userName: p.userName,
          postContent: p.postContent,
          date: p.date,
          numOfLikes: p.numOfLikes,
          imageUrl: p.imageUrl,
          avatarImage: p.avatarImage,
          // ENHANCEMENT 1: clickable PostCard -> DetailScreen, refresh likes on return
          onTap: () => openPost(context, p).then((_) {
            if (mounted) setState(() {});
          }),
        );
      },
    );
  }
}
