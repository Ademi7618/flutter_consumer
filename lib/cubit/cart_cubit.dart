import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_consumer/cubit/cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState([]));

  void add(int id) {
    if (state.items.contains(id)) return;

    final updated = List<int>.from(state.items)..add(id);
    emit(CartState(updated));
  }
}