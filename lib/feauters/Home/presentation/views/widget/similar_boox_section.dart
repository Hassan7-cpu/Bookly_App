import 'package:bookly_app/core/utils/style.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/similar_boox_list_view.dart';
import 'package:flutter/material.dart';

class SimilarBooksSection extends StatelessWidget {
  const SimilarBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'You can also like',
          style: Style.textStyle14.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        SimilarBooksListView(),
      ],
    );
  }
}
