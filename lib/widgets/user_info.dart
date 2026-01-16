import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:instagram/widgets/custom_text.dart';

class UserInfo extends StatelessWidget {
  final String userImage;
  final int? followerNumber;
  const UserInfo({super.key, required this.userImage, this.followerNumber});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Colors.pinkAccent,
                Colors.pinkAccent,
                Colors.orangeAccent,
              ],
            ),
          ),
          child: CircleAvatar(
            radius: 45,
            backgroundImage: NetworkImage(userImage),
          ),
        ),
        Gap(20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(txt: "2", fontsized: 24, fontweighte: FontWeight.bold),
            CustomText(txt: "post"),
          ],
        ),
        Gap(30),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              txt: followerNumber == null ? "18K" : "${followerNumber}K",
              fontsized: 24,
              fontweighte: FontWeight.bold,
            ),
            CustomText(txt: "followers"),
          ],
        ),
        Gap(30),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(txt: "300", fontsized: 24, fontweighte: FontWeight.bold),
            CustomText(txt: "following"),
          ],
        ),
      ],
    );
  }
}
