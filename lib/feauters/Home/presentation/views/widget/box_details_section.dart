import 'package:bookly_app/core/utils/style.dart';
import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/book_rating.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/box_action.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/custom_book_image.dart';
import 'package:flutter/material.dart';

class BookDetailsSection extends StatelessWidget {
  const BookDetailsSection({super.key, required this.bookModel});
final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: mediaQuery * .17),
           child: CustomBookImage(imageurl: bookModel.volumeInfo.imageLinks?.thumbnail ??''),
        ),
        const SizedBox(height: 10),
        Text(bookModel.volumeInfo.title??'No Title', style: Style.textStyle30,
        textAlign: TextAlign.center,
        ),
        const SizedBox(height: 3),
        Opacity(
          opacity: .7,
          child: Text(
            bookModel.volumeInfo.authors?[0] ??'Unknown Author' ,
            style: Style.textStyle18.copyWith(fontStyle: FontStyle.italic),
          ),
        ),
        const SizedBox(height: 3),
        BookRarting(
          book_counte: bookModel.volumeInfo.ratingsCount ?? 0,
          book_rating: bookModel.volumeInfo.averageRating ?? 0,
          mainAxisAlignment: MainAxisAlignment.center),
        const SizedBox(height: 15),
        BooksAction(bookModel: bookModel,),
      ],
    );
  }
}
