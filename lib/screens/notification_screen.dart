import 'package:material_ui/material_ui.dart';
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
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Madison Smith',
            avatarPath: 'assets/images/madison.png',
            post: 'my favs puppies! <3',
            description: 'commented: "They are so adorable!"',
            activityIcon: Icons.mode_comment,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Jordan Lee',
            avatarPath: 'assets/images/jordan.png',
            post: 'my favs puppies! <3',
            description: 'liked your post.',
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Alex Johnson',
            avatarPath: 'assets/images/alex1.png',
            post: 'best movie of 2026',
            description: 'commented: "I need to watch this!"',
            activityIcon: Icons.mode_comment,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Maria',
            avatarPath: 'assets/images/maria.jpg',
            post: 'Neytiri and jake forever',
            description: 'liked your post.',
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Alicia',
            avatarPath: 'assets/images/alicia.jpg',
            post: 'will be my forever multo',
            description: 'commented: "So sweet!"',
            activityIcon: Icons.mode_comment,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Jordan Lee',
            avatarPath: 'assets/images/jordan.png',
            post: 'Your name is...',
            description: 'shared your post.',
            activityIcon: Icons.share,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Madison Smith',
            avatarPath: 'assets/images/madison.png',
            post: 'Slaying demons, one post at a time.',
            description: 'liked your post.',
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Maria',
            avatarPath: 'assets/images/maria.jpg',
            post: 'Embracing the neon nights and temple lights.',
            description: 'commented: "Love the lights!"',
            activityIcon: Icons.mode_comment,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Alex Johnson',
            avatarPath: 'assets/images/alex1.png',
            post: 'Saving this Pampanga church for our future "I dos."',
            description: 'shared your post.',
            activityIcon: Icons.share,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Alicia',
            avatarPath: 'assets/images/alicia.jpg',
            post: 'i love my xixi #forever #onlyjohn #11:11',
            description: 'liked your post.',
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Crisanta',
            avatarPath: 'assets/images/crisanta.png',
            post: 'best movie of 2026',
            description: 'commented: "That looks amazing!"',
            activityIcon: Icons.mode_comment,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Michal Alerta',
            avatarPath: 'assets/images/prettiepic.jpg',
            post: 'Neytiri and jake forever',
            description: 'liked your post.',
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Alex Johnson',
            avatarPath: 'assets/images/alex1.png',
            post: 'my favs puppies! <3',
            description: 'shared your post.',
            activityIcon: Icons.share,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Jordan Lee',
            avatarPath: 'assets/images/jordan.png',
            post: 'will be my forever multo',
            description: 'commented: "Aww!"',
            activityIcon: Icons.mode_comment,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Maria',
            avatarPath: 'assets/images/maria.jpg',
            post: 'Your name is...',
            description: 'liked your post.',
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Alicia',
            avatarPath: 'assets/images/alicia.jpg',
            post: 'Slaying demons, one post at a time.',
            description: 'shared your post.',
            activityIcon: Icons.share,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Madison Smith',
            avatarPath: 'assets/images/madison.png',
            post: 'Embracing the neon nights and temple lights.',
            description: 'commented: "Beautiful!"',
            activityIcon: Icons.mode_comment,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Crisanta',
            avatarPath: 'assets/images/crisanta.png',
            post: 'Saving this Pampanga church for our future "I dos."',
            description: 'liked your post.',
            activityIcon: Icons.favorite,
          ),
          Divider(height: 1),
          NotificationWidget(
            name: 'Jordan Lee',
            avatarPath: 'assets/images/jordan.png',
            post: 'Pawsitive vibes only!',
            description: 'shared your post.',
            activityIcon: Icons.share,
          ),
        ],
      ),
    );
  }
}
