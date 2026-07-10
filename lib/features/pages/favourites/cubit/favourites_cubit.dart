import 'package:app/config/cache_helper.dart';
import 'package:app/features/pages/home/models/product_model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'favourites_state.dart';

class FavCubit extends Cubit<FavState> {
  FavCubit() : super(FavouritesInitial());

  final List<ProductModel> favoriteItems = [];

  void addToFavorite(ProductModel product) {
    final index = favoriteItems.indexWhere(
      (item) => item.id == product.id,
    );

    if (index == -1) {
      favoriteItems.add(product);
    } else {
      favoriteItems.removeAt(index);
    }

    emit(FavouritesUpdated(List.from(favoriteItems)));
  }

  bool isFavorite(ProductModel product) {
    return favoriteItems.any((item) => item.id == product.id);
  }
  
  
}