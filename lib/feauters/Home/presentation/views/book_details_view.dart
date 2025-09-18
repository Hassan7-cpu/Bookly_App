import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/presentation/manager/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/book_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetailsView extends StatefulWidget {
  const BookDetailsView({super.key, required this.bookModel});
final BookModel bookModel;
  @override
  State<BookDetailsView> createState() => _BookDetailsViewState();
}

class _BookDetailsViewState extends State<BookDetailsView> {
 @override
void initState() {
  super.initState();
  context.read<SimilarBooksCubit>().fetchSimilarBooks(
    category: widget.bookModel.volumeInfo.categories?[0] ?? 'programming',
  );
}

  @override

  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: BookDetailsViewBody(
      books: widget.bookModel,
    ),),);
  }
}
