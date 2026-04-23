import 'package:flutter/material.dart';
import 'package:serious_homework1/src/core/const/color/Appcolors.dart';
import 'package:serious_homework1/src/core/const/images/Appimages.dart';
import 'package:serious_homework1/src/core/widgets/CustomContainer.dart';
import 'package:serious_homework1/src/core/widgets/Customtext.dart';
import 'package:serious_homework1/src/features/SignUp/screens/sign_up_screnn.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Appimages.onboardingBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 400),
            Customtext(
              text: 'welcome',
              fontsize: 14,
              color: AppColors.textPrimary,
            ),
            SizedBox(height: 10),
            Customtext(text: 'Remotely.io', fontsize: 27),
            SizedBox(height: 10),
            Customtext(
              text:
                  'We serve you with the best gadgets for your home workspace',
              fontsize: 12,
            ),
            SizedBox(height: 15),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpScrenn()),
                );
              },
              child: CustomContainer(text: 'Browse Shop'),
            ),
            SizedBox(height: 15),
            Center(
              child: Customtext(
                text: 'Log in',
                fontsize: 15,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
