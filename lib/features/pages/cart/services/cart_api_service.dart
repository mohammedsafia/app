import 'package:dio/dio.dart';

class CartApiService {
  final Dio dio = Dio();
  Future<void> sendCartData(List<Map<String, dynamic>> cartData) async {
    try {
      await dio.post('https://dummyjson.com/carts/add', data: {
        'userId': 1,
        'products': cartData,
      });
    } catch (e) {
      rethrow;
    }
  }
  }
