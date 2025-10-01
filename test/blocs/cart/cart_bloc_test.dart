import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:food_ordering/presentation/blocs/cart/cart_bloc.dart';
import 'package:food_ordering/presentation/blocs/cart/cart_event.dart';
import 'package:food_ordering/presentation/blocs/cart/cart_state.dart';
import 'package:food_ordering/domain/entities/menu_item.dart';

void main() {
  late CartBloc cartBloc;

  final item1 = MenuItem(id: '1', name: 'Burger', price: 80.0);
  final item2 = MenuItem(id: '2', name: 'Pizza', price: 100.0);

  setUp(() {
    cartBloc = CartBloc();
  });

  tearDown(() {
    cartBloc.close();
  });

  blocTest<CartBloc, CartState>(
    'adds an item to the cart',
    build: () => cartBloc,
    act: (bloc) => bloc.add(AddToCartEvent(item1)),
    expect: () => [
      CartState(cartItems: [item1]),
    ],
  );

  blocTest<CartBloc, CartState>(
    'removes an item from the cart',
    build: () => cartBloc,
    seed: () => CartState(cartItems: [item1, item2]),
    act: (bloc) => bloc.add(RemoveFromCartEvent(item1)),
    expect: () => [
      CartState(cartItems: [item2]),
    ],
  );

  blocTest<CartBloc, CartState>(
    'clears the cart',
    build: () => cartBloc,
    seed: () => CartState(cartItems: [item1, item2]),
    act: (bloc) => bloc.add(ClearCartEvent()),
    expect: () => [
      CartState(cartItems: []),
    ],
  );
}