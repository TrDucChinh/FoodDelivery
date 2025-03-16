import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'greeting_event.dart';
part 'greeting_state.dart';

class GreetingBloc extends Bloc<GreetingEvent, GreetingState> {
  Timer? _timer;

  GreetingBloc() : super(GreetingInitial()) {
    on<UpdateGreeting>(_onUpdateGreeting);
    
    // Initial update
    add(UpdateGreeting());
    
    // Update greeting every minute
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      add(UpdateGreeting());
    });
  }

  void _onUpdateGreeting(UpdateGreeting event, Emitter<GreetingState> emit) {
    final hour = DateTime.now().hour;
    String greeting;
    
    if (hour < 12) {
      greeting = 'Good Morning!';
    } else if (hour < 17) {
      greeting = 'Good Afternoon!';
    } else if (hour < 21) {
      greeting = 'Good Evening!';
    } else {
      greeting = 'Good Night!';
    }
    
    emit(GreetingLoaded(greeting));
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
} 