// ignore_for_file: unused_import

import 'package:bookly_app/constant.dart';
import 'package:bookly_app/core/utils/style.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/books_list_view.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/custom_app_bar.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/feature_list_view_book.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: homePadding, child: CustomAppBar()),
              FeatureListViewBook(),
              SizedBox(height: 35),
              Padding(
                padding: homePadding,
                child: Text('Newest Books', style: Style.textStyle18),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
       const BooksListView(),
      ],
    );
  }
}
