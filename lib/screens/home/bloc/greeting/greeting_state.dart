part of 'greeting_bloc.dart';

abstract class GreetingState extends Equatable {
  const GreetingState();

  @override
  List<Object> get props => [];
}

class GreetingInitial extends GreetingState {}

class GreetingLoaded extends GreetingState {
  final String greeting;

  const GreetingLoaded(this.greeting);

  @override
  List<Object> get props => [greeting];
} 