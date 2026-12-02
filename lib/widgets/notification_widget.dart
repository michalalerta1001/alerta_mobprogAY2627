import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
