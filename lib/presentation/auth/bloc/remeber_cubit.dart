import 'package:hydrated_bloc/hydrated_bloc.dart';

class RemeberCubit extends HydratedCubit<bool> {
  RemeberCubit() : super(false);

  void updateRemeber(bool value) {
    emit(value);
    print('RemeberCubit: $value');// Log trang thai
  }

  @override
  bool? fromJson(Map<String, dynamic> json) {
     print("Loaded Remember Me state from storage: ${json['remember']}");
    return json['remember'] as bool;
  }

  @override
  Map<String, dynamic>? toJson(bool state) {
    print("Saving Remember Me state: $state");
    return {'remember': state};
  }
}
