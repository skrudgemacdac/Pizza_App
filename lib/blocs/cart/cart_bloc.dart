import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../cart_item.dart';
import 'package:pizza_repository/pizza_repository.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    final currentItems = state is CartUpdated ? (state as CartUpdated).items : <CartItem>[];

    final existingIndex = currentItems.indexWhere(
          (item) => item.pizza.pizzaId == event.pizza.pizzaId,
    );

    List<CartItem> updatedItems;
    if (existingIndex != -1) {
      updatedItems = List.from(currentItems);
      updatedItems[existingIndex] = updatedItems[existingIndex].copyWith(
        quantity: updatedItems[existingIndex].quantity + 1,
      );
    } else {
      updatedItems = [...currentItems, CartItem(pizza: event.pizza)];
    }

    emit(CartUpdated(updatedItems));
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    if (state is! CartUpdated) return;
    final items = (state as CartUpdated).items;
    final updatedItems = items
        .where((item) => item.pizza.pizzaId != event.pizza.pizzaId)
        .toList();
    emit(CartUpdated(updatedItems));
  }

  void _onUpdateQuantity(UpdateQuantity event, Emitter<CartState> emit) {
    if (state is! CartUpdated) return;
    final items = (state as CartUpdated).items;
    final updatedItems = items.map((item) {
      if (item.pizza.pizzaId == event.pizza.pizzaId) {
        return item.copyWith(quantity: event.newQuantity);
      }
      return item;
    }).toList();
    emit(CartUpdated(updatedItems));
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    emit(const CartUpdated([]));
  }
}