import 'package:face_book_c14/screens/home/widgets/post_item_widget.dart';
import 'package:flutter/material.dart';

class PostSection extends StatelessWidget {
  const PostSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => PostItemWidget(),
      separatorBuilder: (context, index) => Divider(),
      itemCount: 10,
    );
  }
}
