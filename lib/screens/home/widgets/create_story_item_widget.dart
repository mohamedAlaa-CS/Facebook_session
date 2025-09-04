import 'package:face_book_c14/core/app_assets.dart';
import 'package:face_book_c14/core/app_colors.dart';
import 'package:flutter/material.dart';

class CreateStoryItemWidget extends StatelessWidget {
  const CreateStoryItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Column(
      children: [
        Expanded(
          flex: 3,
          child: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(15),
                  topLeft: Radius.circular(15),
                ),
                child: Image.asset(
                  AppAssets.modelOneImage,
                  width: size.width * 0.35,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: -15,
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColor.white, width: 2)),
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: AppColor.blue,
                    child: Icon(
                      Icons.add,
                      color: AppColor.white,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        SizedBox(height: 12),
        Expanded(
          flex: 1,
          child: Text(
            textAlign: TextAlign.center,
            'Create a\n Story',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        )
      ],
    );
  }
}
