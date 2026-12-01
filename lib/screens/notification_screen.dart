import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          NotificationWidget(
            name: 'Madison Smith',
            avatarPath: 'assets/images/madison.png',
            post: 'Pawsitive vibes only!',
            description: 'liked your post.',
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Madison Smith',
            avatarPath: 'assets/images/madison.png',
            post: 'my favs puppies! <3',
            description: 'commented: "They are so adorable!"',
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Alex Johnson',
            avatarPath: 'assets/images/alex1.png',
            post: 'Meet my cutiee pup!',
            description: 'liked your post.',
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Jordan Lee',
            avatarPath: 'assets/images/jordan.png',
            post: 'Pawsitive vibes only!',
            description: 'commented: "Puppies make every day better!"',
          ),
        ],
      ),
    );
  }
}
