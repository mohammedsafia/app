
class ProductModel {
  final int id;//primary type
  final String title;
  final double price;
  final String description;
  final String category;
  final String thumbnail;
  List<Review>? reviews;//not primary type بحتاج اعمله مودل لوحده

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.thumbnail ,
    required this.reviews
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: json['category'],
      thumbnail: json['thumbnail'],//لازم الاسم ده يكون نفس الاسم اللى فى ملف json عندى حتى لو مسميه غلط فوق 
      reviews: json['reviews'] != null
          ? (json['reviews'] as List).map((i) => Review.fromJson(i)).toList()
          : null,
    );
  }
  
}
class Review {
  int? rating;
  String? comment;
  String? reviewerName;

  Review({this.rating, this.comment, this.reviewerName});

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      rating: json['rating'],
      comment: json['comment'],
      reviewerName: json['reviewerName'],
    );
  }
}

