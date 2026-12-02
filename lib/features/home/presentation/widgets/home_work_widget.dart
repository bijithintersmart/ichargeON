

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class HomeWorkItems extends StatelessWidget {
  final String image;
  final Widget? imageWidget;
  final String step;
  final String desc;
  const HomeWorkItems(
      {
    super.key,
    required this.image,
    required this.step,
    required this.desc,
    this.imageWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            imageWidget ??
                SvgPicture.asset(
              image,
              fit: BoxFit.cover,
              width: 100,
              height: 100,
            ),
            SizedBox(width: 20),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NormalText(
                    text: step,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      letterSpacing: .9,
                      fontFamily: 'Golos Text',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 3),
                  NormalText(
                    text: desc,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      letterSpacing: .9,
                      fontFamily: 'Golos Text',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        SizedBox(height: 10),
        Divider(),
      ],
    );
  }
}
