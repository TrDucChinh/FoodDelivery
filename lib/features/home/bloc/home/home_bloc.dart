import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/restaurant_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final RestaurantRepository repository;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  HomeBloc({required this.repository}) : super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<RefreshHomeData>(_onRefreshHomeData);
    on<ToggleCategoriesVisibility>(_onToggleCategoriesVisibility);
    on<ToggleRestaurantsVisibility>(_onToggleRestaurantsVisibility);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    try {
      emit(HomeLoading());
      
      // Get current user
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Get user data from Firestore
      final userDoc = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('User data not found');
      }

      final userData = userDoc.data()!;
      
      // Get categories and restaurants
      final categories = await repository.getCategories();
      final restaurants = await repository.getRestaurants();

      emit(
        HomeLoaded(
          categories: categories,
          restaurants: restaurants,
          userData: {
            'id': currentUser.uid,
            'name': userData['name'] ?? '',
            'email': currentUser.email ?? '',
            'phone': userData['phone'] ?? '',
            'address': userData['address'] ?? '',
            'avatar': userData['avatar'] ?? '',
          },
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onRefreshHomeData(
    RefreshHomeData event,
    Emitter<HomeState> emit,
  ) async {
    try {
      // Get current user
      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('User not authenticated');
      }

      // Get user data from Firestore
      final userDoc = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('User data not found');
      }

      final userData = userDoc.data()!;

      final categories = await repository.getCategories();
      final restaurants = await repository.getRestaurants();
      
      if (state is HomeLoaded) {
        final currentState = state as HomeLoaded;
        emit(currentState.copyWith(
          categories: categories,
          restaurants: restaurants,
          userData: {
            'id': currentUser.uid,
            'name': userData['name'] ?? '',
            'email': currentUser.email ?? '',
            'phone': userData['phone'] ?? '',
            'address': userData['address'] ?? '',
            'avatar': userData['avatar'] ?? '',
          },
        ),);
      } else {
        emit(HomeLoaded(
          categories: categories, 
          restaurants: restaurants,
          userData: {
            'id': currentUser.uid,
            'name': userData['name'] ?? '',
            'email': currentUser.email ?? '',
            'phone': userData['phone'] ?? '',
            'address': userData['address'] ?? '',
            'avatar': userData['avatar'] ?? '',
          },
        ),);
      }
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void _onToggleCategoriesVisibility(ToggleCategoriesVisibility event, Emitter<HomeState> emit) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(currentState.copyWith(
        showAllCategories: !currentState.showAllCategories,
      ),);
    }
  }

  void _onToggleRestaurantsVisibility(ToggleRestaurantsVisibility event, Emitter<HomeState> emit) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      emit(currentState.copyWith(
        showAllRestaurants: !currentState.showAllRestaurants,
      ),);
    }
  }
}
