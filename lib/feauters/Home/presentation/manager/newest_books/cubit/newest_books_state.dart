part of 'newest_books_cubit.dart';

sealed class NewestBboksState extends Equatable {
  const NewestBboksState();

  @override
  List<Object> get props => [];
}

final class NewestBboksInitial extends NewestBboksState {}
final class NewestBboksLoading extends NewestBboksState {}
final class NewestBboksFailure extends NewestBboksState {
   final String errormessage;
const  NewestBboksFailure( this.errormessage);

}
final class NewestBboksSuccess extends NewestBboksState {
  final List<BookModel>books;

const  NewestBboksSuccess(this.books);
}
