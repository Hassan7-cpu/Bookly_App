import 'package:bookly_app/constant.dart';
import 'package:bookly_app/core/widget/custom_error_widget.dart';
import 'package:bookly_app/core/widget/custom_loading_indicator.dart';
import 'package:bookly_app/feauters/Home/presentation/manager/newest_books/cubit/newest_books_cubit.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/best_seller_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BooksListView extends StatefulWidget {
  const BooksListView({super.key});

  @override
  State<BooksListView> createState() => _BooksListViewState();
}

class _BooksListViewState extends State<BooksListView> {
  @override
  void initState() {
    super.initState();
    context.read<NewestBooksCubit>().NewestSellerBooks();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBooksCubit, NewestBboksState>(
      builder: (context, state) {
        if (state is NewestBboksSuccess) {
          return SliverPadding(
            padding: homePadding,
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: BookListViewItem(
                      bookModel: state.books[index],
                    ),
                  );
                },
                childCount: state.books.length,
              ),
            ),
          );
        } else if (state is NewestBboksFailure) {
          return SliverToBoxAdapter(
            child: CustomErrorWidget(errormessage: state.errormessage),
          );
        } else {
          return const SliverToBoxAdapter(
            child: CustomLoadingIndicator(),
          );
        }
      },
    );
  }
}
