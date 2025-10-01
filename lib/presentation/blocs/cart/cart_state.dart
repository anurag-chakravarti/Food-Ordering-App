import 'package:equatable/equatable.dart';
import '../../../domain/entities/menu_item.dart';

class CartState extends Equatable {
  final List<MenuItem> cartItems;

  const CartState({required this.cartItems});

  CartState copyWith({List<MenuItem>? cartItems}) {
    return CartState(cartItems: cartItems ?? this.cartItems);
  }

  @override
  List<Object?> get props => [cartItems];
}