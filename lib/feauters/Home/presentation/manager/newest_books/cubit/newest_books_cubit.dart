// ignore_for_file: depend_on_referenced_packages, non_constant_identifier_names

import 'package:bloc/bloc.dart';
import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBboksState> {
  NewestBooksCubit(this.homeRepo) : super(NewestBboksInitial());
  final HomeRepo homeRepo;
Future<void> NewestSellerBooks()async{
  emit(NewestBboksLoading());
var result=await homeRepo.   fetchNewestBooks();
  result.fold((failure){
    emit(NewestBboksFailure(failure.errormessage));
  }, (books){
    emit(NewestBboksSuccess( books));
  });
}
}
