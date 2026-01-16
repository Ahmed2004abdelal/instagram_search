import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:instagram/widgets/custom_text.dart';

class ButtonsCard extends StatelessWidget {
  const ButtonsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //following
        Container(
          padding: EdgeInsets.symmetric(horizontal: 33, vertical: 5),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              CustomText(txt: "Following", fontweighte: FontWeight.bold),
              Icon(Icons.keyboard_arrow_down_sharp),
            ],
          ),
        ),
        Gap(10),
        //message
        Container(
          padding: EdgeInsets.symmetric(horizontal: 33, vertical: 6.6),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              CustomText(txt: "Message", fontweighte: FontWeight.bold),
            ],
          ),
        ),
        Gap(10),
        //icon
        Container(
          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(children: [Icon(Icons.person_add_alt)]),
        ),
      ],
    );
  }
}
