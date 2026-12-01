import 'package:flutter/material.dart';
import 'package:alerta/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        // Post WITHOUT image
        NewsfeedCard(
          userName: 'Madison Smith',
          avatarPath: 'assets/images/madison.png',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 1111,
        ),
        // Post WITH image
        NewsfeedCard(
          userName: 'Michal Alerta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'Pawsitive vibes only!',
          date: 'November 23, 2026',
          numOfLikes: 3000,
          hasImage: true,
          imagePath: 'assets/images/doggooo.jpg',
        ),
        NewsfeedCard(
          userName: 'Michal Alerta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'my favs puppies! <3',
          date: 'November 30, 2026',
          numOfLikes: 1000,
          hasImage: true,
          imagePath: 'assets/images/dogs 2.png',
        ),
        NewsfeedCard(
          userName: 'Michal Alerta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'Meet my cutiee pup!',
          date: 'April 7, 2021',
          numOfLikes: 1000,
          hasImage: true,
          imagePath: 'assets/images/dogs 3.png',
        ),
      ],
    );
  }
}
