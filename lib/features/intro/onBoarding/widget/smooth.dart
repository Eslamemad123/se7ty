import 'package:flutter/material.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/services/local/local_helper.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class smooth extends StatelessWidget {
  const smooth({
    super.key,
    required this.controller,
    required this.currentPage,
  });

  final PageController controller;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        //   smoth
        SmoothPageIndicator(
          onDotClicked: (index) {
            controller.animateToPage(
              index,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          },
          controller: controller,
          count: 3,
          effect: ExpandingDotsEffect(
            dotColor: AppColors.greyColor,
            dotWidth: 10,
            spacing: 5,
            dotHeight: 10,
            activeDotColor: AppColors.primaryBlueColor,
          ),
        ),
        if (currentPage == 2)
          MainButton(
            buttonText: 'هيا بنا',
            onPressed: () {
              LocalHelper.isOnBoardingShown(true);

              pushAndRemoveUntil(context: context, route: Routes.welcom);
            },
            width: 100,
            height: 45,
          ),
      ],
    );
  }
}
