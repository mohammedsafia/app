part of 'favourites_cubit.dart';

@immutable
sealed class FavState {}

final class FavouritesInitial extends FavState {}

final class FavouritesUpdated extends FavState {
  final List<ProductModel> products;
  FavouritesUpdated(this.products);
}
