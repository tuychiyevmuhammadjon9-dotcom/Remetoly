import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:serious_homework1/src/core/service/Api_service.dart';
import 'package:serious_homework1/src/features/SignUp/cubit/Register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  // * birinchi xolat
  RegisterCubit() : super(RegisterIntialState());

  Future<void> register({required String username, email, password}) async {
    emit(RegisterLoadingState());
    try {
      final result = await ApiService.register(
        email: email,
        password: password,
        username: username,
      );
      emit(CodeSentState(code: result));
    } catch (e) {
      HapticFeedback.vibrate();
      emit(RegisterErrorState(errorText: e.toString()));
    }
  }
}
