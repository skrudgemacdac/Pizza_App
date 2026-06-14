part of 'cart_bloc.dart';

sealed class CartState extends Equatable {
  const CartState();
  @override
  List<Object> get props => [];
}

final class CartInitial extends CartState {}

final class CartUpdated extends CartState {
  final List<CartItem> items;
  const CartUpdated(this.items);

  double get totalAmount => items.fold(0, (sum, item) => sum + item.totalPrice);
  @override
  List<Object> get props => [items];
}
