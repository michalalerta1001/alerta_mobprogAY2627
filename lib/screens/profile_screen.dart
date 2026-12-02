import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/newsfeed_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: ScreenUtil().setHeight(155),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  image: const DecorationImage(
                    image: AssetImage('assets/images/coverphoto.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                left: ScreenUtil().setWidth(20),
                bottom: -ScreenUtil().setHeight(45),
                child: CircleAvatar(
                  radius: ScreenUtil().setSp(48),
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: ScreenUtil().setSp(44),
                    backgroundImage: const AssetImage(
                      'assets/images/prettiepic.jpg',
                    ),
                  ),
                ),
              ),
              Positioned(
                left: ScreenUtil().setWidth(91),
                bottom: -ScreenUtil().setHeight(36),
                child: CircleAvatar(
                  radius: ScreenUtil().setSp(14),
                  backgroundColor: Colors.grey[300],
                  child: Icon(
                    Icons.camera_alt,
                    size: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(52)),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil().setWidth(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'Michal Alerta',
                  fontSize: ScreenUtil().setSp(22),
                  color: Colors.black,
                  fontWeight: FontWeight.w900,
                ),
                SizedBox(height: ScreenUtil().setHeight(3)),
                CustomText(
                  text: 'xixi♡',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                SizedBox(height: ScreenUtil().setHeight(6)),
                Row(
                  children: [
                    CustomText(
                      text: '1M',
                      fontSize: ScreenUtil().setSp(13),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(4)),
                    CustomText(
                      text: 'Followers',
                      fontSize: ScreenUtil().setSp(13),
                      color: Colors.grey,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(6)),
                    Icon(
                      Icons.circle,
                      size: ScreenUtil().setSp(4),
                      color: Colors.grey,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(6)),
                    CustomText(
                      text: '1 following',
                      fontSize: ScreenUtil().setSp(13),
                      color: Colors.grey,
                    ),
                  ],
                ),
                SizedBox(height: ScreenUtil().setHeight(12)),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        buttonName: 'Follow',
                        outlineColor: Colors.grey,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: CustomButton(
                        buttonName: 'Message',
                        outlineColor: Colors.grey,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: ScreenUtil().setHeight(8)),
          TabBar(
            indicatorColor: fbDarkPrimary,
            labelColor: fbPrimary,
            unselectedLabelColor: Colors.black,
            tabs: const [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(children: [_posts(), _about(), _photos()]),
          ),
        ],
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(4)),
      children: const [
        NewsfeedCard(
          userName: 'Michal Alerta',
          avatarPath: 'assets/images/prettiepic.jpg',
          postContent: 'Saving this Pampanga church for our future "I dos."',
          date: 'July 20, 2025',
          numOfLikes: 99,
          hasImage: true,
          imagePath: 'assets/images/xixi.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: EdgeInsets.all(ScreenUtil().setSp(16)),
      children: [
        CustomText(
          text: "Hi! I'm Michal, a student who loves learning new things, exploring creativity, and making the most out of life. I'm someone who enjoys simple things, meaningful moments, and experiences that help me grow as a person.",
          fontSize: ScreenUtil().setSp(14),
          color: Colors.grey[800]!,
        ),
        SizedBox(height: ScreenUtil().setHeight(18)),
        CustomText(
          text: 'MY INTERESTS & HOBBIES',
          fontSize: ScreenUtil().setSp(18),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: ScreenUtil().setHeight(8)),
        CustomText(
          text: '♡ Watching K-dramas and action movies\n♡ Playing online games\n♡ Baking sweet treats and trying new recipes\n♡ Loves singing and dance tiktok trends',
          fontSize: ScreenUtil().setSp(14),
          color: Colors.grey[800]!,
        ),
        SizedBox(height: ScreenUtil().setHeight(18)),
        CustomText(
          text: 'A LITTLE MORE ABOUT ME',
          fontSize: ScreenUtil().setSp(18),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: ScreenUtil().setHeight(8)),
        CustomText(
          text: "I'm someone who values family, faith, genuine connections, and personal growth. I enjoy trying new things, making memories, and appreciating the little things in life. I believe that every experience teaches us something and that there's always room to learn, grow, and become a better version of ourselves.",
          fontSize: ScreenUtil().setSp(14),
          color: Colors.grey[800]!,
        ),
        SizedBox(height: ScreenUtil().setHeight(18)),
        CustomText(
          text: 'LIFE MOTTO',
          fontSize: ScreenUtil().setSp(18),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: ScreenUtil().setHeight(8)),
        CustomText(
          text: '"Growing, glowing, and becoming the person I\'m meant to be."',
          fontSize: ScreenUtil().setSp(14),
          color: Colors.grey[800]!,
        ),
      ],
    );
  }

  Widget _photos() {
    const photos = ['assets/images/prettiepic.jpg', 'assets/images/xixi.jpg'];

    return GridView.count(
      primary: false,
      padding: EdgeInsets.all(ScreenUtil().setSp(12)),
      crossAxisCount: 2,
      crossAxisSpacing: ScreenUtil().setSp(8),
      mainAxisSpacing: ScreenUtil().setSp(8),
      children: [
        for (final photo in photos)
          ClipRRect(
            borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
            child: Image.asset(photo, fit: BoxFit.cover),
          ),
      ],
    );
  }
}
