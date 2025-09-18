import 'package:flutter/material.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsetsGeometry.zero,
      itemBuilder: (context, builder) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(""),
        );
      },
    );
  }
}
