import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadHomeData extends HomeEvent {}

class RefreshHomeData extends HomeEvent {}

class ToggleCategoriesVisibility extends HomeEvent {}

class ToggleRestaurantsVisibility extends HomeEvent {}