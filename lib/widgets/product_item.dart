import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_consumer/cubit/cart_state.dart';
import '../cubit/cart_cubit.dart';
import '../models/product.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(product.name),

      trailing: BlocSelector<CartCubit, CartState, bool>(
        selector: (state) => state.items.contains(product.id),
        builder: (context, isInCart) {
          return ElevatedButton(
            onPressed: isInCart
                ? null
                : () => context.read<CartCubit>().add(product.id),
            child: Text(isInCart ? "Добавлено" : "Добавить"),
          );
        },
      ),
    );
  }
}