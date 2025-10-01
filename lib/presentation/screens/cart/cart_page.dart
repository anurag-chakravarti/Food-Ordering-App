import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ✅ Import your domain entity for menu items
import '../../../../domain/entities/menu_item.dart';

// ✅ Import Bloc + State + Events properly
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_state.dart';
import '../../blocs/cart/cart_event.dart';
import '../confirmation/confirmation_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Your Cart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Clear Cart',
            onPressed: () {
              // ✅ Clear all items from cart
              context.read<CartBloc>().add(ClearCartEvent());
            },
          ),
        ],
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          final cartItems = state.cartItems;

          if (cartItems.isEmpty) {
            return const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
            );
          }

          // ✅ Calculate total
          double total = cartItems.fold(
            0,
                (sum, item) => sum + item.price,
          );

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return ListTile(
                      title: Text(item.name,
                          style: const TextStyle(color: Colors.white)),
                      subtitle: Text(
                        '₹${item.price.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.orangeAccent),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.remove_circle_outline,
                            color: Colors.redAccent),
                        onPressed: () {
                          // ✅ Remove single item from cart
                          context
                              .read<CartBloc>()
                              .add(RemoveFromCartEvent(item));
                        },
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.black,
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total: ₹${total.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.orangeAccent,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        )),
                    ElevatedButton(
                      onPressed: () {
                        final totalAmount = cartItems.fold(0.0, (sum, item) => sum + item.price);

                        context.read<CartBloc>().add(ClearCartEvent());

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ConfirmationPage(totalAmount: totalAmount),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      child: const Text('Place Order', style: TextStyle(color: Colors.black)),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}