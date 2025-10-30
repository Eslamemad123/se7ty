import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';

class NoDoctorFound extends StatelessWidget {
  const NoDoctorFound({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'لا يوجد دكاتره في هذا القسم ',
            style: TextStyles.headline.copyWith(
              color: AppColors.primaryBlueColor,
            ),
          ),
          Gap(20),
          SizedBox(
            width: 300,
            height: 300,
            child: SvgPicture.asset(AppAssets.noSearchSVG),
          ),
        ],
      ),
    );
  }
}
