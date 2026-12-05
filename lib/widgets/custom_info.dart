import 'package:alerta_mobprog/constants.dart';
import 'package:alerta_mobprog/screens/detail_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarImage,
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage;
  final String date;
  final int numOfLikes;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: post,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl,
              profileImageUrl: avatarImage,
            ),
          ),
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(25),
            backgroundColor: fbLightPrimary,
            backgroundImage: avatarImage.isEmpty
                ? null
                : AssetImage(avatarImage),
            child: avatarImage.isEmpty
                ? Icon(
                    Icons.person,
                    color: Colors.white,
                    size: ScreenUtil().setSp(25),
                  )
                : null,
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(20),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
