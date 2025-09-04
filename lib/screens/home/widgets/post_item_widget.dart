import 'package:face_book_c14/core/app_assets.dart';
import 'package:face_book_c14/core/app_colors.dart';
import 'package:flutter/material.dart';

class PostItemWidget extends StatelessWidget {
  const PostItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Ink(
          color: AppColor.white,
          child: ListTile(
            hoverColor: AppColor.white,
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage(
                AppAssets.modelOneImage,
              ),
            ),
            title: Text(
              'Route',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
              ),
            ),
            subtitle: Row(
              children: [
                Text(
                  '8h .',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  Icons.public,
                  size: 20,
                ),
              ],
            ),
            trailing: Icon(
              Icons.more_horiz_outlined,
              color: AppColor.black,
            ),
          ),
        ),
        Image.asset(AppAssets.routeImage),
        Row(
          children: [
            IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
            IconButton(onPressed: () {}, icon: Icon(Icons.comment)),
            IconButton(onPressed: () {}, icon: Icon(Icons.send)),
            Spacer(),
            IconButton(onPressed: () {}, icon: Icon(Icons.bookmark)),
          ],
        )
      ],
    );
  }
}
