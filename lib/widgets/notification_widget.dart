import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:alerta_mobprog/screens/detail_screen.dart';

import 'custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarPath,
    this.activityIcon,
  });

  final String name;
  final String post;
  final String description;
  final String avatarPath;
  final IconData? activityIcon;

  ({String date, int likes, String image, String owner, String ownerProfile})
  _postDetails() {
    switch (post) {
      case 'Pawsitive vibes only!':
        return (
          date: 'November 23, 2026',
          likes: 3000,
          image: 'assets/images/doggooo.jpg',
          owner: 'Crisanta',
          ownerProfile: 'assets/images/crisanta.png',
        );
      case 'my favs puppies! <3':
        return (
          date: 'November 21, 2026',
          likes: 1000,
          image: 'assets/images/dogs 2.png',
          owner: 'Crisanta',
          ownerProfile: 'assets/images/crisanta.png',
        );
      case 'best movie of 2026':
        return (
          date: 'November 20, 2026',
          likes: 876,
          image: 'assets/images/hungergames.jpg',
          owner: 'Crisanta',
          ownerProfile: 'assets/images/crisanta.png',
        );
      case 'Neytiri and jake forever':
        return (
          date: 'November 18, 2026',
          likes: 543,
          image: 'assets/images/fireash.jpg',
          owner: 'Crisanta',
          ownerProfile: 'assets/images/crisanta.png',
        );
      case 'will be my forever multo':
        return (
          date: 'November 12, 2026',
          likes: 421,
          image: 'assets/images/multoo.jpg',
          owner: 'Madison Smith',
          ownerProfile: 'assets/images/madison.png',
        );
      case 'Your name is...':
        return (
          date: 'November 5, 2026',
          likes: 333,
          image: 'assets/images/urname.jpg',
          owner: 'Crisanta',
          ownerProfile: 'assets/images/crisanta.png',
        );
      case 'Slaying demons, one post at a time.':
        return (
          date: 'October 30, 2026',
          likes: 222,
          image: 'assets/images/demon.jpg',
          owner: 'Madison Smith',
          ownerProfile: 'assets/images/madison.png',
        );
      case 'Embracing the neon nights and temple lights.':
        return (
          date: 'September 15, 2026',
          likes: 187,
          image: 'assets/images/japan.jpg',
          owner: 'Crisanta',
          ownerProfile: 'assets/images/crisanta.png',
        );
      case 'Saving this Pampanga church for our future "I dos."':
        return (
          date: 'July 20, 2025',
          likes: 99,
          image: 'assets/images/xixi.jpg',
          owner: 'Michal Alerta',
          ownerProfile: 'assets/images/prettiepic.jpg',
        );
      case 'i love my xixi #forever #onlyjohn #11:11':
        return (
          date: 'November 27, 2026',
          likes: 1111,
          image: '',
          owner: 'Madison Smith',
          ownerProfile: 'assets/images/madison.png',
        );
      default:
        return (
          date: 'November 27, 2026',
          likes: 1111,
          image: '',
          owner: 'Michal Alerta',
          ownerProfile: 'assets/images/prettiepic.jpg',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = _postDetails();

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(
              userName: details.owner,
              postContent: post,
              date: details.date,
              numOfLikes: details.likes,
              imageUrl: details.image,
              profileImageUrl: details.ownerProfile,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(22),
                  backgroundImage: AssetImage(avatarPath),
                ),
                if (activityIcon != null)
                  Positioned(
                    right: ScreenUtil().setSp(-4),
                    bottom: ScreenUtil().setSp(-2),
                    child: Container(
                      padding: EdgeInsets.all(ScreenUtil().setSp(3)),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        activityIcon,
                        size: ScreenUtil().setSp(15),
                        color: Colors.blue,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                  ),
                  CustomText(
                    text: 'Post: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            SizedBox(width: ScreenUtil().setSp(8)),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
