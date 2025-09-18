import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/core/widget/custom_error_widget.dart';
import 'package:bookly_app/core/widget/custom_loading_indicator.dart';
import 'package:bookly_app/feauters/Home/presentation/manager/featured_books/featured_books_cubit.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FeatureListViewBook extends StatelessWidget {
  const FeatureListViewBook({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit,FeaturedBooksState>(
      builder: (context, state){
       if(state is FeaturedBooksSuccess){
         return SizedBox(
          height: MediaQuery.of(context).size.height * 0.3,
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: (){
                     GoRouter.of(context).push(AppRouter.bookView,extra: state.books[index]);
                  },
                  child: CustomBookImage(
                    imageurl: state.books[index].volumeInfo.imageLinks?.thumbnail ??'',
                  ),
                ),
              );}
              ),
         );
       }else if(state is FeaturedBooksFailure){
return CustomErrorWidget(errormessage: state.errormessage);
       }else{
return CustomLoadingIndicator();
       }
            },
    );
  }
}
