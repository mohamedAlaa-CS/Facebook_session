import 'package:face_book_c14/core/app_assets.dart';
import 'package:flutter/material.dart';

class CreatePostSection extends StatelessWidget {
  const CreatePostSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(
              AppAssets.modelOneImage,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'What’s in Your Mind?',
              maxLines: 1,
              style: TextStyle(
                overflow: TextOverflow.ellipsis,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: ImageIcon(
              AssetImage(AppAssets.galleryIcon),
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
