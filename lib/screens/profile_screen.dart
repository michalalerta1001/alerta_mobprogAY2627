import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(55),
            backgroundImage: const AssetImage('assets/images/profile.png'),
          ),
          SizedBox(height: ScreenUtil().setHeight(12)),
          CustomText(
            text: 'Michal Alerta',
            fontSize: ScreenUtil().setSp(22),
            color: Colors.black,
            fontWeight: FontWeight.w900,
          ),
        ],
      ),
    );
  }
}
