import 'package:flutter_bloc/flutter_bloc.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial()) {
    on<OrderStarted>(_onStarted);
    on<OrderAdded>(_onOrderAdded);
  }

  void _onStarted(OrderStarted event, Emitter<OrderState> emit) {
    emit(OrderLoading());
    try {
      if (state is OrderLoaded) {
        emit(state);
      } else {
        emit(OrderLoaded(orders: []));
      }
    } catch (e) {
      emit(OrderError(message: e.toString()));
    }
  }

  void _onOrderAdded(OrderAdded event, Emitter<OrderState> emit) {
    if (state is OrderLoaded) {
      try {
        final currentState = state as OrderLoaded;
        final updatedOrders = [event.order, ...currentState.orders];
        emit(OrderLoaded(orders: updatedOrders));
      } catch (e) {
        emit(OrderError(message: e.toString()));
      }
    }
  }
} 