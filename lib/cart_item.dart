import 'package:equatable/equatable.dart';
import 'package:pizza_repository/pizza_repository.dart';

class CartItem extends Equatable {
  final Pizza pizza;
  final int quantity;

  const CartItem({
    required this.pizza,
    this.quantity = 1,
  });

  double get totalPrice =>
      (pizza.price - (pizza.price * pizza.discount / 100)) * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      pizza: pizza,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object> get props => [pizza.pizzaId, quantity];   // ← Важно!
}