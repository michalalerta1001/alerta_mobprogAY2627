import 'package:material_ui/material_ui.dart';
import 'package:alerta_mobprog/widgets/newsfeed_card.dart';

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
          postContent: 'i love my xixi #forever #onlyjohn #11:11',
          date: 'November 27, 2026',
          numOfLikes: 1111,
        ),
        // Post WITH image
        NewsfeedCard(
          userName: 'Crisanta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'Pawsitive vibes only!',
          date: 'November 23, 2026',
          numOfLikes: 3000,
          hasImage: true,
          imagePath: 'assets/images/doggooo.jpg',
        ),
        NewsfeedCard(
          userName: 'Crisanta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'my favs puppies! <3',
          date: 'November 21, 2026',
          numOfLikes: 1000,
          hasImage: true,
          imagePath: 'assets/images/dogs 2.png',
        ),
        NewsfeedCard(
          userName: 'Crisanta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'best movie of 2026',
          date: 'November 20, 2026',
          numOfLikes: 876,
          hasImage: true,
          imagePath: 'assets/images/hungergames.jpg',
        ),
        NewsfeedCard(
          userName: 'Crisanta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'Neytiri and jake forever',
          date: 'November 18, 2026',
          numOfLikes: 543,
          hasImage: true,
          imagePath: 'assets/images/fireash.jpg',
        ),
        NewsfeedCard(
          userName: 'Madison Smith',
          avatarPath: 'assets/images/madison.png',
          postContent: 'will be my forever multo',
          date: 'November 12, 2026',
          numOfLikes: 421,
          hasImage: true,
          imagePath: 'assets/images/multoo.jpg',
        ),
        NewsfeedCard(
          userName: 'Crisanta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'Your name is...',
          date: 'November 5, 2026',
          numOfLikes: 333,
          hasImage: true,
          imagePath: 'assets/images/urname.jpg',
        ),
        NewsfeedCard(
          userName: 'Madison Smith',
          avatarPath: 'assets/images/madison.png',
          postContent: 'Slaying demons, one post at a time.',
          date: 'October 30, 2026',
          numOfLikes: 222,
          hasImage: true,
          imagePath: 'assets/images/demon.jpg',
        ),
        NewsfeedCard(
          userName: 'Crisanta',
          avatarPath: 'assets/images/crisanta.png',
          postContent: 'Embracing the neon nights and temple lights.',
          date: 'September 15, 2026',
          numOfLikes: 187,
          hasImage: true,
          imagePath: 'assets/images/japan.jpg',
        ),
        NewsfeedCard(
          userName: 'Michal Alerta',
          avatarPath: 'assets/images/prettiepic.jpg',
          postContent:
              'Saving this Pampanga church for our future "I dos." ⛪🤍',
          date: 'July 20, 2025',
          numOfLikes: 99,
          hasImage: true,
          imagePath: 'assets/images/xixi.jpg',
        ),
      ],
    );
  }
}
