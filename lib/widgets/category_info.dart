import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:instagram/widgets/custom_text.dart';

class CategoryInfo extends StatelessWidget {
  final List img;
  final String category;
  const CategoryInfo({super.key, required this.img, required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(txt: "${category}"),
        Gap(9),
        Row(
          children: [
            Transform.rotate(angle: -10, child: Icon(Icons.link)),
            Gap(9),
            CustomText(
              txt: "http://jednvrnvirnv.com",
              fontweighte: FontWeight.w600,
            ),
          ],
        ),

        Gap(13),
        Row(
          children: [
            SizedBox(
              height: 40,
              width: (img.length * 27.0) + 10,
              child: Stack(
                children: [
                  for (int i = 0; i < img.length; i++)
                    Positioned(
                      left: i * 20.0,
                      child: CircleAvatar(
                        backgroundColor: Colors.black,
                        radius: 20,
                        child: CircleAvatar(
                          radius: 19,
                          backgroundImage: NetworkImage(img[1]),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              width: 240,
              child: CustomText(
                txt: "followed by vot444,a_ejfne,frfrf and messi",
                fontweighte: FontWeight.bold,
                maxline: 2,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
