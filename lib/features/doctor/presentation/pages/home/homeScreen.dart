import 'package:flutter/material.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/utils/colors.dart';

class HomeScrrenDoctor extends StatelessWidget {
  const HomeScrrenDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlueColor,
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            pushAndRemoveUntil(context: context, route: Routes.welcom);
          },
          child: Text('go to welcom page'),
        ),
      ),
    );
  }
}
