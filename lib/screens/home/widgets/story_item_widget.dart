import 'package:face_book_c14/core/app_assets.dart';
import 'package:face_book_c14/core/app_colors.dart';
import 'package:flutter/material.dart';

class StoryItemWidget extends StatelessWidget {
  const StoryItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            AppAssets.modelTwoImage,
            width: size.width * 0.35,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 10,
          left: 10,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                  image: AssetImage(AppAssets.modelOneImage),
                  fit: BoxFit.cover),
              border: Border.all(color: AppColor.blue, width: 3),
            ),
          ),
        )
      ],
    );
  }
}
