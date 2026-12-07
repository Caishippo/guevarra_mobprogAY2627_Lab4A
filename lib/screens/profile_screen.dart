import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guevarra_mobprog/constants.dart';
import 'package:guevarra_mobprog/widgets/custom_button.dart';
import 'package:guevarra_mobprog/widgets/custom_info.dart';
import 'package:guevarra_mobprog/widgets/custom_text.dart';
import 'package:guevarra_mobprog/data/posts_data.dart';
import 'package:guevarra_mobprog/screens/detail_screen.dart';
import 'package:guevarra_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // ENHANCEMENT 1 & 2: customize name, followers and following
  static const String _profileName = 'Rica Guevarra';
  static const String _followers = '1.2K';
  static const String _following = '350';
  static const String _avatarUrl =
      'https://api.dicebear.com/9.x/avataaars/png?seed=Rica';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: fbLightPrimary,
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://picsum.photos/seed/profile_cover/800/400',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ProfileAvatar(
                          imagePath: _avatarUrl,
                          radius: ScreenUtil().setWidth(50),
                          fallbackLetter: _profileName[0],
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _profileName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(Icons.circle, size: ScreenUtil().setSp(5), color: Colors.grey),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  for (final t in ['Posts', 'About', 'Photos'])
                    Tab(
                      child: CustomText(
                        text: t,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().screenHeight,
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Wall posts: PostCard reused, only my posts, clickable -> DetailScreen
  Widget _posts() {
    final mine = posts.where((p) => p.userName == _profileName).toList();
    return SingleChildScrollView(
      child: Column(
        children: [
          for (final p in mine)
            PostCard(
              userName: p.userName,
              postContent: p.postContent,
              date: p.date,
              numOfLikes: p.numOfLikes,
              imageUrl: p.imageUrl,
              avatarImage: p.avatarImage,
              onTap: () => openPost(context, p).then((_) {
                if (mounted) setState(() {});
              }),
            ),
        ],
      ),
    );
  }

  // About tab (about me) reusing CustomInfo
  Widget _about() {
    return Column(
      children: const [
        CustomInfo(
          name: 'Studies',
          post: 'BS Information Technology',
          description: 'National University Manila',
          leadingIcon: Icons.school,
        ),
        CustomInfo(
          name: 'Lives in',
          post: 'Metro Manila, Philippines',
          description: 'Pasig City',
          leadingIcon: Icons.home,
        ),
        CustomInfo(
          name: 'Interests',
          post: 'Coding, trading and building apps',
          description: 'Mobile and web development',
          leadingIcon: Icons.favorite,
        ),
      ],
    );
  }

  // ENHANCEMENT 5: Photos tab using GridView
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        for (var i = 1; i <= 6; i++)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              'https://picsum.photos/seed/rica_photo$i/200/300',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: fbLightPrimary,
                child: const Icon(Icons.broken_image),
              ),
            ),
          ),
      ],
    );
  }
}
