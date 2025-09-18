// ignore_for_file: non_constant_identifier_names
import 'package:bookly_app/core/utils/style.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookRarting extends StatelessWidget {
  const BookRarting({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start, 
    required this.book_rating, 
    required this.book_counte,
  });
  final dynamic book_rating;
  final int book_counte;
  final MainAxisAlignment mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Icon(FontAwesomeIcons.solidStar, color: Color(0xffFFDD4F), size: 20),
        SizedBox(width: 6.3),
        Text(book_rating.toString(), style: Style.textStyle16),
        SizedBox(width: 5),
        Opacity(opacity: .5, child: Text('($book_counte)', style: Style.textStyle14)),
      ],
    );
  }
}
