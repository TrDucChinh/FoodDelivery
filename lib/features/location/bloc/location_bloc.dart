import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../core/api.dart';

// Events
abstract class LocationEvent {}

class CheckLocationPermission extends LocationEvent {}
class GetCurrentAddress extends LocationEvent {}

// States
abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationPermissionGranted extends LocationState {}

class LocationPermissionDenied extends LocationState {}

class LocationPermissionDeniedForever extends LocationState {}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}

class CurrentAddressLoaded extends LocationState {
  final String address;
  CurrentAddressLoaded(this.address);
}

// Bloc
class LocationBloc extends Bloc<LocationEvent, LocationState> {
  LocationBloc() : super(LocationInitial()) {
    on<CheckLocationPermission>(_onCheckLocationPermission);
    on<GetCurrentAddress>(_onGetCurrentAddress);
  }

  Future<void> _onCheckLocationPermission(
    CheckLocationPermission event,
    Emitter<LocationState> emit,
  ) async {
    try {
      emit(LocationLoading());

      // Check if location services are enabled
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(LocationError('Location services are disabled.'));
        return;
      }

      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(LocationPermissionDenied());
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        emit(LocationPermissionDeniedForever());
        return;
      }

      emit(LocationPermissionGranted());
      // After permission is granted, get the current address
      add(GetCurrentAddress());
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }

  Future<void> _onGetCurrentAddress(
    GetCurrentAddress event,
    Emitter<LocationState> emit,
  ) async {
    try {
      emit(LocationLoading());

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Get address from coordinates using Goong API
      final url = 'https://rsapi.goong.io/Geocode?latlng=${position.latitude},${position.longitude}&api_key=$goongApiKey';
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['results'] != null && data['results'].isNotEmpty) {
          final address = data['results'][0]['formatted_address'] ?? 'Unknown location';
          emit(CurrentAddressLoaded(address));
        } else {
          emit(LocationError('Could not get address from coordinates'));
        }
      } else {
        emit(LocationError('Failed to get address from API'));
      }
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }
} 