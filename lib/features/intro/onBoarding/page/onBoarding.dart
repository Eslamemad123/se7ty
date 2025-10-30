import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/services/local/local_helper.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/intro/onBoarding/widget/onBoardingModel.dart';
import 'package:se7ty/features/intro/onBoarding/widget/smooth.dart';

class OnBoardingScreen extends StatefulWidget {
  OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  var controller = PageController();

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 6),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.whiteColor,
              ),
              onPressed: () {
                LocalHelper.isOnBoardingShown(true);
                pushAndRemoveUntil(context: context, route: Routes.welcom);
              },

              child: Text(
                'تخطي',
                style: TextStyle(color: AppColors.primaryBlueColor),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              onPageChanged: (value) {
                setState(() {
                  currentPage = value;
                });
              },
              itemBuilder: (context, index) {
                return Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Spacer(),
                      SizedBox(
                        width: 300,
                        height: 300,
                        child: SvgPicture.asset(onboardingList[index].image),
                      ),
                      Spacer(),

                      Text(
                        onboardingList[index].title,
                        style: TextStyles.headline.copyWith(
                          color: AppColors.primaryBlueColor,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        onboardingList[index].description,
                        textAlign: TextAlign.center,

                        style: TextStyle(fontSize: 16),
                      ),
                      Spacer(flex: 3),
                    ],
                  ),
                );
              },
              itemCount: onboardingList.length,
              controller: controller,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: SizedBox(
              height: 60,
              child: smooth(controller: controller, currentPage: currentPage),
            ),
          ),
        ],
      ),
    );
  }
}
