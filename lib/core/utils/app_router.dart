import 'package:bookly_app/core/utils/services_locator.dart';
import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/data/repos/home_repo_impl.dart';
import 'package:bookly_app/feauters/Home/presentation/manager/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app/feauters/Home/presentation/views/book_details_view.dart';
import 'package:bookly_app/feauters/Home/presentation/views/home_view.dart';
import 'package:bookly_app/feauters/search/presentation/view/search_view.dart';
import 'package:bookly_app/feauters/splash/presentation/views/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  // GoRouter configuration
  static const String homeView = '/homeview';
  static const String bookView = '/bookview';
  static const String searchView = '/searchview';
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),
      GoRoute(path: homeView, builder: (context, state) => HomeView()),
      GoRoute(path: searchView, builder: (context, state) => SearchView()),
        GoRoute(path: bookView, builder: (context, state) => BlocProvider(
          create: (context) => SimilarBooksCubit(getIt.get<HomeRepoImpl>()),
          child: BookDetailsView(
            bookModel: state.extra as BookModel,
          ))),
    ],
  );
}
