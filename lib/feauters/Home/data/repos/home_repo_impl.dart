// ignore_for_file: deprecated_member_use

import 'package:bookly_app/core/errors/failures.dart';
import 'package:bookly_app/core/utils/api_services.dart';
import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/data/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

 class HomeRepoImpl implements HomeRepo{
final  ApiServices apiServices;

  HomeRepoImpl(this.apiServices);
  @override
  Future<Either<Failure, List<BookModel>>> fetchNewestBooks() async{
  try {
var data =await apiServices.get(endpoint: 'volumes?q=programming&filtering=free-ebooks&sorting=newest');
  List<BookModel> books=[];
  for (var item in data['items']) {
    books.add(BookModel.fromJson(item));
  }
  return right(books);
}  catch (e) {
if(e is DioError){
  return  left(ServerFailure.fromDioError(e));
}
return left(ServerFailure(e.toString()));
}
}

  @override
  Future<Either<Failure, List<BookModel>>> fetchFuturedBooks()async {
   try {
var data =await apiServices.get(endpoint: 'volumes?q=subject:programming&filtering=free-ebooks');
  List<BookModel> books=[];
  for (var item in data['items']) {
    books.add(BookModel.fromJson(item));
  }
  return right(books);
}  catch (e) {
if(e is DioError){
  return   left(ServerFailure.fromDioError(e));
}
return left(ServerFailure(e.toString()));
}
}

  @override
 Future<Either<Failure, List<BookModel>>> fetchSimilarBooks({
  required String category,
})
 async{
  try {
var data =await apiServices.get(endpoint:'volumes?q=subject:programming&filtering=free-ebooks&sorting=relevance');
  List<BookModel> books=[];
  for (var item in data['items']) {
    books.add(BookModel.fromJson(item));
  }
  return right(books);
}  catch (e) {
if(e is DioError){
  return  left(ServerFailure.fromDioError(e));
}
return left(ServerFailure(e.toString()));
}
  }}