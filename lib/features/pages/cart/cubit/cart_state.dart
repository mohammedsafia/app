part of 'cart_cubit.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdatedState extends CartState {
  final List<CartItemModel> items;
  final double totalPrice;

  CartUpdatedState({required this.items, required this.totalPrice});
}