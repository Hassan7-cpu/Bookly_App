import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/box_details_section.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/custom_app_bar_box_details.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/similar_boox_section.dart';
import 'package:flutter/material.dart';

class BookDetailsViewBody extends StatelessWidget {
  const BookDetailsViewBody({super.key, required this.books});
  final BookModel books;
  @override
  Widget build(BuildContext context) {
    return  CustomScrollView(
      physics: BouncingScrollPhysics(),
  slivers: [
    SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomAppBarBoookDetails(),
            BookDetailsSection(bookModel: books),
            const SizedBox(height: 20),
            SimilarBooksSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    ),
  ],
);

  }
}
