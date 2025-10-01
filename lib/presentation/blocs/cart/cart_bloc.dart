import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/menu_item.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState(cartItems: [])) {
    on<AddToCartEvent>((event, emit) {
      final updated = List<MenuItem>.from(state.cartItems)..add(event.item);
      emit(state.copyWith(cartItems: updated));
    });

    on<RemoveFromCartEvent>((event, emit) {
      final updated = List<MenuItem>.from(state.cartItems)..remove(event.item);
      emit(state.copyWith(cartItems: updated));
    });

    on<ClearCartEvent>((event, emit) {
      emit(CartState(cartItems: []));
    });
  }
}