import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';

class itemCardBooking extends StatelessWidget {
  const itemCardBooking({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Gap(15),
        Icon(icon, color: AppColors.primaryBlueColor),
        const Gap(15),
        Expanded(
          child: Text(
            text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyles.body.copyWith(fontSize: 18),
          ),
        ),
      ],
    );
  }
}
