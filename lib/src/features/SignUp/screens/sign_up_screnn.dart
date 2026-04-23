import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/const/images/Appimages.dart';
import 'package:serious_homework1/src/core/widgets/CustomContainer.dart';
import 'package:serious_homework1/src/core/widgets/CustomHi.dart';
import 'package:serious_homework1/src/core/widgets/CustomSignbottom.dart';
import 'package:serious_homework1/src/core/widgets/Customauthrow.dart';
import 'package:serious_homework1/src/core/widgets/Custominput.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';
import 'package:serious_homework1/src/features/Otp/screens/otp_screen.dart';
import 'package:serious_homework1/src/features/SignUp/cubit/Register_cubit.dart';
import 'package:serious_homework1/src/features/SignUp/cubit/Register_state.dart';
import 'package:toastification/toastification.dart';

class SignUpScrenn extends StatefulWidget {
  const SignUpScrenn({super.key});

  @override
  State<SignUpScrenn> createState() => _SignUpScrennState();
}

class _SignUpScrennState extends State<SignUpScrenn> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController usernamecontroller = TextEditingController();
  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    usernamecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterErrorState) {
            toastification.show(
              type: ToastificationType.error,
              title: Text(state.errorText),
            );
          } else if (state is CodeSentState) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => OtpScreen(email: emailcontroller.text),
              ),
            );
            toastification.show(
              type: ToastificationType.success,
              title: Text('Sizning kirish Kodingiz ${state.code}'),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),
              CustomHi(),
              SizedBox(height: 5),
              Row(
                children: [
                  Customtext(
                    text: 'Welcome to',
                    fontsize: 20,
                    color: AppColors.black,
                  ),
                  Customtext(
                    text: ' Remotely.io',
                    fontsize: 20,
                    color: AppColors.textPrimary,
                  ),
                ],
              ),
              SizedBox(height: 20),
              CustomSignbottom(
                text: ' Sign Up with Google',
                logo: Appimages.google,
              ),
              SizedBox(height: 7),
              CustomSignbottom(
                text: ' Sign Up with Facebook',
                logo: Appimages.facebook,
              ),
              SizedBox(height: 10),
              Center(
                child: Customtext(
                  text: 'OR',
                  fontsize: 11,
                  color: AppColors.textGrey,
                ),
              ),
              SizedBox(height: 20),
              Customtext(text: 'Email', fontsize: 11, color: AppColors.black),
              SizedBox(height: 3),

              CustomInputWidget(
                controller: emailcontroller,
                hintText: 'Eg. jamesburnes@gmail.com',
              ),
              SizedBox(height: 10),
              Customtext(
                text: 'Username',
                fontsize: 11,
                color: AppColors.black,
              ),
              SizedBox(height: 3),

              CustomInputWidget(
                controller: usernamecontroller,
                hintText: 'Your name',
              ),
              SizedBox(height: 10),
              Customtext(
                text: 'Password',
                fontsize: 11,
                color: AppColors.black,
              ),
              SizedBox(height: 3),
              CustomInputWidget(
                controller: passwordcontroller,
                hintText: '123123123',
              ),
              SizedBox(height: 50),
              GestureDetector(
                onTap: () {
                  context.read<RegisterCubit>().register(
                    username: usernamecontroller.text,
                    email: emailcontroller.text,
                    password: passwordcontroller.text,
                  );
                },
                child: CustomContainer(text: 'Sign Up'),
              ),
              Spacer(),
              Customauthrow(text: 'Don’t have an account?', text2: 'Login')
            ],
          ),
        ),
      ),
    );
  }
}

