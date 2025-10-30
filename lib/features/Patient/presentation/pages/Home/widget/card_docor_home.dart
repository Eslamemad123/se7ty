import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/data/model/cardHomeModel.dart';

class CardDocorSpecialty extends StatelessWidget {
  CardDocorSpecialty({super.key, required this.cart});
  CardModel cart;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      width: 150,
      height: 220,
      decoration: BoxDecoration(
        color: cart.cardBackground,
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: cart.cardBackground.withValues(alpha: .8),
            offset: Offset(0, 0),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),

        child: Stack(
          children: [
            Positioned(
              top: -30,
              right: -30,
              child: CircleAvatar(
                backgroundColor: cart.cardLightColor,
                radius: 70,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SvgPicture.asset(
                      AppAssets.doctorCardSVG,
                      width: 100,
                      height: 100,
                    ),
                    Text(
                      textAlign: TextAlign.center,
                      cart.specialization,
                      style: TextStyles.title.copyWith(
                        color: AppColors.whiteColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
