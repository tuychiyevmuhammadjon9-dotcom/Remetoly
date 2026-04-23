// ignore: file_names
import 'package:bloc/bloc.dart';
import 'package:serious_homework1/src/core/service/Api_service.dart';
import 'package:serious_homework1/src/features/Otp/cubit/Otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpInitialState());

  Future<void> confirmCode({
    required String email,
    required String code,
  }) async {
    emit(OtpLoadingState());
    try {
      await ApiService.otpConfirm(email: email, code: code);
      emit(AuthentificatedState());
    } catch (e) {
      emit(OtpErrorState(errorText: e.toString()));
    }
  }
}
