import 'package:bookly_app/core/utils/app_router.dart' show AppRouter;
import 'package:bookly_app/core/utils/style.dart';
import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/book_rating.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookListViewItem extends StatelessWidget {
  const BookListViewItem({super.key, required this.bookModel});
 final  BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(AppRouter.bookView,extra: bookModel);
      },
      child: SizedBox(
        height: 125,
        child: Row(
          children: [
           CustomBookImage(imageurl:bookModel.volumeInfo.imageLinks?.thumbnail ??"" ,),
            SizedBox(width: 30),
Expanded(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        bookModel.volumeInfo.title ?? 'No Title',
        style: Style.textStyle20,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      const SizedBox(height: 3),
      Text(
        bookModel.volumeInfo.authors?[0] ?? 'Unknown Author',
        style: Style.textStyle14,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      const SizedBox(height: 3),
      Row(
        children: [
          Text('Free', style: Style.textStyle20),
          const Spacer(),
          BookRarting(
            book_rating: bookModel.volumeInfo.averageRating ?? 0,
            book_counte: bookModel.volumeInfo.ratingsCount ?? 0,
          ),
        ],
      ),
    ],
  ),
)
          ],
        ),
      ),
    );
  }
}
