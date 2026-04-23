import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/const/images/Appimages.dart';
import 'package:serious_homework1/src/core/widgets/CustomContainer.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';
import 'package:serious_homework1/src/features/Login/screens/login_screen.dart';
import 'package:serious_homework1/src/features/Otp/cubit/Otp_cubit.dart';
import 'package:serious_homework1/src/features/Otp/cubit/Otp_state.dart';
import 'package:serious_homework1/src/features/SignUp/screens/sign_up_screnn.dart';
import 'package:toastification/toastification.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.email});
  final String email;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();
  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.otpbackground,
      body: BlocListener<OtpCubit, OtpState>(
        listener: (context, state) {
          if (state is OtpLoadingState) {
            showDialog(
              context: context,
              builder: (context) => CircularProgressIndicator(),
            );
          } else if (state is AuthentificatedState) {
            Navigator.pop(context);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => SizedBox()),
              (_) => false,
            );
          } else if (state is OtpErrorState) {
            Navigator.pop(context);
            toastification.show(
              type: ToastificationType.error,
              title: Text(state.errorText),
            );
          }
        },

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset(Appimages.back, width: 15, height: 15),
              ),
              SizedBox(height: 30),
              Center(
                child: Image.asset(
                  Appimages.otplogo,
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 0),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Customtext(
                  textalign: TextAlign.center,

                  text: 'Verify Your Account',
                  fontsize: 30,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Customtext(
                  textalign: TextAlign.center,
                  text:
                      'We\'ve sent a 4-digit code to your email.Please enter it below to continue.',
                  fontsize: 12,
                  color: AppColors.textGrey,
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 230,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Pinput(
                        length: 6,
                        defaultPinTheme: PinTheme(
                          height: 40,
                          width: 30,
                          decoration: BoxDecoration(
                            color: AppColors.boxGrey,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.boxBorder),
                          ),
                        ),
                        focusedPinTheme: PinTheme(
                          height: 40,
                          width: 30,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.primary),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Customtext(
                            text: 'Didn\'t receive the code? ',
                            fontsize: 12,
                            color: AppColors.textGrey,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignUpScrenn(),
                                ),
                              );
                            },
                            child: Customtext(
                              text: 'Resend',
                              fontsize: 12,
                              color: AppColors.textGold,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: CustomContainer(
                          text: 'Verify & Continue',
                          color: AppColors.textGold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Customtext(
                      text: 'SECURE VERIFICATION',
                      fontsize: 11,
                      color: AppColors.textGrey,
                    ),
                    SizedBox(height: 5),
                    Customtext(
                      textalign: TextAlign.center,
                      text:
                          'By verifying, you confirm access to the email providedduring registration. Standard data rates may apply.',
                      fontsize: 11,
                      color: AppColors.textGrey,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
