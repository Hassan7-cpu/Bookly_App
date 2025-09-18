import 'package:bookly_app/core/errors/failures.dart';
import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo{
   Future<Either<Failure,List<BookModel>>> fetchNewestBooks();
    Future<Either<Failure,List<BookModel>>> fetchFuturedBooks();
     Future<Either<Failure,List<BookModel>>> fetchSimilarBooks({required String category});
}