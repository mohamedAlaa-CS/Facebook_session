import 'package:face_book_c14/screens/home/widgets/create_story_item_widget.dart';
import 'package:face_book_c14/screens/home/widgets/story_item_widget.dart';
import 'package:flutter/material.dart';

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 12),
      scrollDirection: Axis.horizontal,
      separatorBuilder: (context, index) => SizedBox(width: 10),
      itemCount: 10,
      itemBuilder: (context, index) {
        if (index == 0) {
          return CreateStoryItemWidget();
        } else {
          return StoryItemWidget();
        }
      },
    );
  }
}
