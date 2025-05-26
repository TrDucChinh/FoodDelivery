import '../../../../models/cart_item_model.dart';
import '../../../order/page/bloc/order_bloc.dart';

abstract class CartEvent {}

class CartStarted extends CartEvent {
  CartStarted();
}

class CartItemAdded extends CartEvent {
  final CartItem item;

  CartItemAdded(this.item);
}

class CartItemRemoved extends CartEvent {
  final String itemId;

  CartItemRemoved(this.itemId);
}

class CartItemIncremented extends CartEvent {
  final String itemId;

  CartItemIncremented(this.itemId);
}

class CartItemDecremented extends CartEvent {
  final String itemId;

  CartItemDecremented(this.itemId);
}

class CartOrderPlaced extends CartEvent {
  final OrderBloc orderBloc;

  CartOrderPlaced(this.orderBloc);
}

class SyncCartQuantities extends CartEvent {
  final Map<String, int> quantities;

  SyncCartQuantities(this.quantities);
}

class UpdateDeliveryAddress extends CartEvent {
  final String address;
  UpdateDeliveryAddress(this.address);
}