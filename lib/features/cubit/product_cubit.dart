import 'package:app/error/faliure.dart';
import 'package:app/features/models/product_model.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final List<ProductModel> products = [];
  ProductCubit() : super(ProductInitial());
  Future<List<ProductModel>> getAllProducts() async {
    try {
  emit(ProductLoading());
  Response response = await Dio().get('https://dummyjson.com/products');
  for (var i = 0; i < response.data["products"].length; i++) {
      ProductModel product = ProductModel.fromJson(response.data["products"][i]);
      products.add(product);
      emit(ProductSuccess(products));
      
    }
} on DioException catch (e) {
  /* if(e.type == DioExceptionType.connectionTimeout){
    emit(ProductFailure("Connection TimeOut"));
  } */
   /* if(e.type == DioExceptionType.badResponse){
    emit(ProductFailure("Check your path"));
   
  } */
  emit(ProductFailure(errorMessage: ApiErrorHandler.handle(e) ));
}
    
    return products;
  }

}
