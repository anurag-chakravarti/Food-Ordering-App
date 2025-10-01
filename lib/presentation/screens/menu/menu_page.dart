import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/menu_item.dart';
import '../../blocs/menu/menu_bloc.dart';
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_event.dart';
import '../cart/cart_page.dart'; // Ensure this path matches your structure

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<MenuBloc, MenuState>(
        builder: (context, state) {
          if (state is MenuLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MenuLoaded) {
            return ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final item = state.items[index];
                return Card(
                  color: Colors.grey[900],
                  child: ListTile(
                    title: Text(item.name, style: const TextStyle(color: Colors.white)),
                    subtitle: Text(
                      '₹${item.price.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.orangeAccent),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: Colors.orangeAccent),
                      onPressed: () {
                        context.read<CartBloc>().add(AddToCartEvent(item));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item.name} added to cart'),
                            duration: const Duration(milliseconds: 800),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          } else if (state is MenuError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}