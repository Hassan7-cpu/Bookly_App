import 'package:bookly_app/core/utils/function/lancher_url.dart';
import 'package:bookly_app/feauters/Home/data/models/book_model/book_model.dart';
import 'package:bookly_app/feauters/Home/presentation/views/widget/custom_button.dart';
import 'package:flutter/material.dart';

class BooksAction extends StatelessWidget {
  const BooksAction({super.key, required this.bookModel});
final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, right: 25),
      child:  Row(
        children: [
          Expanded(
            child: CustomButton(
              title: '19.19\$',
              backgroundColor: Colors.white,
              textColor: Colors.black,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
          ),
          Expanded(
            child: CustomButton(
             onPressed: ()async {          
              CustomLaunchUrl(context,bookModel.volumeInfo.previewLink);
             },
              fontSize: 16,
              title: getText(bookModel),
              backgroundColor: Color(0xffEF8262),
              textColor: Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String  getText(BookModel bookModel){
if(bookModel.volumeInfo.previewLink ==null){
  return'No Aviliable';
}else{
  return 'Preview';
}
  }
}
