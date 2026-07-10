import 'package:app/error/faliure.dart';
import 'package:app/features/pages/home/models/product_model.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final List<ProductModel> allproducts = [];
  List<ProductModel> filteredProducts = [];

  ProductCubit() : super(ProductInitial());
  Future<List<ProductModel>> getAllProducts() async {
    try {
  emit(ProductLoading());
  allproducts.clear();
  Response response = await Dio().get('https://dummyjson.com/products');
  for (var i = 0; i < response.data["products"].length; i++) {
      ProductModel product = ProductModel.fromJson(response.data["products"][i]);
      allproducts.add(product);  
    }
    filteredProducts = List.from(allproducts);
    emit(ProductSuccess(allproducts));
      
} on DioException catch (e) {
 
  emit(ProductFailure(errorMessage: ApiErrorHandler.handle(e) ));
}
    
    return allproducts;
  }
  void filterProducts(String query){
    if (query.isEmpty) {
      filteredProducts = List.from(allproducts);
    } else {
      filteredProducts = allproducts
          .where((product) =>
              product.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    emit(ProductSuccess(filteredProducts));
  }
  


}
    



     /* if(e.type == DioExceptionType.connectionTimeout){
    emit(ProductFailure("Connection TimeOut"));
  } */
   /* if(e.type == DioExceptionType.badResponse){
    emit(ProductFailure("Check your path"));
   
  } */