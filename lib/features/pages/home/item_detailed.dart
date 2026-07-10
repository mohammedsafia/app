import 'package:flutter/material.dart';
import 'package:app/features/pages/home/models/product_model.dart';
import 'package:dio/dio.dart';

class ItemDetailed extends StatelessWidget {
  final int id;
  ItemDetailed({required this.id, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      
      body: FutureBuilder<ProductModel>(
        future: getProductData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final product = snapshot.data!;
            
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: Image.network(product.thumbnail, height: 250, fit: BoxFit.contain)),
                  const SizedBox(height: 20),
                  Text(product.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text('${product.price} \$', style: const TextStyle(fontSize: 20, color: Colors.blue)),
                  const SizedBox(height: 15),
                  Text(product.description, style: const TextStyle(fontSize: 16)),
                  const Divider(height: 40),
                  const Text('Reviews:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  
                  if (product.reviews != null)
                    ...product.reviews!.map((review) => ListTile(
                          title: Text(review.reviewerName ?? 'User'),
                          subtitle: Text(review.comment ?? ''),
                          trailing: Text('${review.rating} ⭐'),
                        ))
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }

  
  Future<ProductModel> getProductData() async {
    Response response = await Dio().get('https://dummyjson.com/products/$id');
    return ProductModel.fromJson(response.data);
  }
}