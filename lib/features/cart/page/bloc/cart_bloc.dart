import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../models/cart_item_model.dart';
import '../../../order/page/bloc/order_event.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../../../models/order_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final List<CartItem> _items = [];
  static const String _defaultAddress = '2118 Thornridge Cir. Syracuse';

  CartBloc() : super(CartInitial()) {
    on<CartStarted>(_onStarted);
    on<CartItemAdded>(_onItemAdded);
    on<CartItemRemoved>(_onItemRemoved);
    on<CartItemIncremented>(_onItemIncremented);
    on<CartItemDecremented>(_onItemDecremented);
    on<CartOrderPlaced>(_onOrderPlaced);
  }

  void _onStarted(CartStarted event, Emitter<CartState> emit) {
    emit(CartLoading());
    try {
      emit(
        CartLoaded(
          items: List.from(_items),
          deliveryAddress: _defaultAddress,
        ),
      );
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  void _onItemAdded(CartItemAdded event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      try {
        final existingIndex = _items.indexWhere(
          (item) => item.id == event.item.id && item.size == event.item.size,
        );

        if (existingIndex != -1) {
          // Update existing item quantity
          final existingItem = _items[existingIndex];
          _items[existingIndex] = existingItem.copyWith(
            quantity: existingItem.quantity + event.item.quantity,
          );
        } else {
          // Add new item
          _items.add(event.item);
        }

        emit(
          CartLoaded(
            items: List.from(_items),
            deliveryAddress: (state as CartLoaded).deliveryAddress,
          ),
        );

        print('Cart items after adding: ${_items.length}');
        _items.forEach(
            (item) => print('${item.title} - Quantity: ${item.quantity}'));
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    } else {
      // If state is not CartLoaded, initialize it
      _items.add(event.item);
      emit(
        CartLoaded(
          items: List.from(_items),
          deliveryAddress: _defaultAddress,
        ),
      );
    }
  }

  void _onItemRemoved(CartItemRemoved event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      try {
        _items.removeWhere((item) => item.id == event.itemId);
        emit(
          CartLoaded(
            items: List.from(_items),
            deliveryAddress: (state as CartLoaded).deliveryAddress,
          ),
        );
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    }
  }

  void _onItemIncremented(CartItemIncremented event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      try {
        final itemIndex = _items.indexWhere((item) => item.id == event.itemId);
        if (itemIndex != -1) {
          final item = _items[itemIndex];
          _items[itemIndex] = item.copyWith(quantity: item.quantity + 1);
          emit(
            CartLoaded(
              items: List.from(_items),
              deliveryAddress: (state as CartLoaded).deliveryAddress,
            ),
          );
        }
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    }
  }

  void _onItemDecremented(CartItemDecremented event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      try {
        final itemIndex = _items.indexWhere((item) => item.id == event.itemId);
        if (itemIndex != -1) {
          final item = _items[itemIndex];
          if (item.quantity > 1) {
            _items[itemIndex] = item.copyWith(quantity: item.quantity - 1);
          } else {
            _items.removeAt(itemIndex);
          }
          emit(
            CartLoaded(
              items: List.from(_items),
              deliveryAddress: (state as CartLoaded).deliveryAddress,
            ),
          );
        }
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    }
  }

  void _onOrderPlaced(CartOrderPlaced event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      try {
        final currentState = state as CartLoaded;
        // Create order from cart items
        final order = Order.fromCartItems(List.from(_items));
        // Clear the cart
        _items.clear();
        // Emit empty cart state
        emit(
          CartLoaded(
            items: [],
            deliveryAddress: currentState.deliveryAddress,
          ),
        );
        // Add order to OrderBloc
        event.orderBloc.add(OrderAdded(order));
      } catch (e) {
        emit(CartError(message: e.toString()));
      }
    }
  }
}
