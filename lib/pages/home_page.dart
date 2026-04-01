import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_consumer/cubit/cart_state.dart';
import '../cubit/cart_cubit.dart';
import '../models/product.dart';
import '../widgets/product_item.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Product> products = List.generate(
    20,
    (index) => Product(id: index, name: "Товар $index"),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Магазин"),
        actions: [
          BlocSelector<CartCubit, CartState, int>(
            selector: (state) => state.items.length,
            builder: (context, count) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Center(
                  child: Text(
                    "🛒 $count",
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              );
            },
          ),
        ],
      ),

      body: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {},
        builder: (context, state) {
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductItem(
                product: products[index],
              );
            },
          );
        },
      ),
    );
  }
}