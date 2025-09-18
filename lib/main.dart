import 'package:bookly_app/constant.dart';
import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/core/utils/services_locator.dart';
import 'package:bookly_app/feauters/Home/data/repos/home_repo_impl.dart';
import 'package:bookly_app/feauters/Home/presentation/manager/featured_books/featured_books_cubit.dart';
import 'package:bookly_app/feauters/Home/presentation/manager/newest_books/cubit/newest_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setupServicerLocator();
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
     providers: [
       BlocProvider(
        create: (context) =>FeaturedBooksCubit(getIt.get<HomeRepoImpl>())..fetchFuturedBooks(),
      ),
      BlocProvider(
        create: (context) =>NewestBooksCubit(getIt.get<HomeRepoImpl>())..NewestSellerBooks(),
      ),
     ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kprimarycolor,
          textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
        ),
      ),
    );
  }
}
