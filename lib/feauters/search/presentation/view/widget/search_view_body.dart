import 'package:bookly_app/constant.dart';
import 'package:bookly_app/core/utils/style.dart';
import 'package:bookly_app/feauters/search/presentation/view/widget/custom_search_text_field.dart';
import 'package:bookly_app/feauters/search/presentation/view/widget/search_result_list_view.dart';
import 'package:flutter/material.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: homePadding,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSearchTextFeild(),
          SizedBox(height: 16),
          Text('Serch Result', style: Style.textStyle18),
          SizedBox(height: 16),
          Expanded(child: SearchResultListView()),
        ],
      ),
    );
  }
}
