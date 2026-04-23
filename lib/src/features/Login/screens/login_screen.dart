import 'package:flutter/material.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/const/images/Appimages.dart';
import 'package:serious_homework1/src/core/widgets/CustomContainer.dart';
import 'package:serious_homework1/src/core/widgets/CustomHi.dart';
import 'package:serious_homework1/src/core/widgets/CustomSignbottom.dart';
import 'package:serious_homework1/src/core/widgets/Customauthrow.dart';
import 'package:serious_homework1/src/core/widgets/Custominput.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';
import 'package:serious_homework1/src/features/SignUp/screens/sign_up_screnn.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100),
            CustomHi(),
            SizedBox(height: 5),
            Customtext(
              text: 'Welcome Back',
              fontsize: 27,
              color: AppColors.black,
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpScrenn()),
                );
              },
              child: CustomSignbottom(
                text: ' Sign Up with Google',
                logo: Appimages.google,
              ),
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
            Customtext(text: 'Password', fontsize: 11, color: AppColors.black),
            SizedBox(height: 3),
            CustomInputWidget(
              controller: passwordcontroller,
              hintText: '123123123',
            ),
            SizedBox(height: 50),
            CustomContainer(text: 'Login'),
            Spacer(),
            Customauthrow(text: 'Forgot password?', text2: 'Sign Up'),
          ],
        ),
      ),
    );
  }
}
