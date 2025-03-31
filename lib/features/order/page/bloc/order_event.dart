import '../../../../models/order_model.dart';

abstract class OrderEvent {}

class OrderStarted extends OrderEvent {}

class OrderAdded extends OrderEvent {
  final Order order;
  OrderAdded(this.order);
} 