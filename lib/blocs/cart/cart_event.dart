part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object> get props => [];
}

class AddToCart extends CartEvent {
  final Pizza pizza;
  const AddToCart(this.pizza);
}

class RemoveFromCart extends CartEvent {
  final Pizza pizza;
  const RemoveFromCart(this.pizza);
}

class UpdateQuantity extends CartEvent {
  final Pizza pizza;
  final int newQuantity;
  const UpdateQuantity(this.pizza, this.newQuantity);

  @override
  List<Object> get props => [pizza.pizzaId, newQuantity];
}

class ClearCart extends CartEvent {}