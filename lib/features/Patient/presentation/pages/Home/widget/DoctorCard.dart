import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';

// ignore: must_be_immutable
class DoctotCard extends StatelessWidget {
  DoctotCard.DoctorCard({
    super.key,
    required this.doctor,
    this.isClickable = true,
  });
  bool? isClickable;
  DoctorModel doctor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isClickable == true) {
          pushTo(context: context, route: Routes.DoctorDetails, extra: doctor);
        }
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.light,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 60,
                width: 60,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.network(doctor.image ?? '', fit: BoxFit.cover),
                ),
              ),
            ),
            Gap(25),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.name ?? '',
                  style: TextStyles.headline.copyWith(
                    color: AppColors.primaryBlueColor,
                  ),
                ),
                Text(
                  doctor.specialization ?? '',
                  style: TextStyles.body.copyWith(color: AppColors.blackColor),
                ),
              ],
            ),
            Spacer(),
            Text(
              doctor.rating.toString(),
              style: TextStyles.title.copyWith(color: AppColors.blackColor),
            ),
            SvgPicture.asset(
              AppAssets.starSVG,
              colorFilter: ColorFilter.mode(AppColors.yellow, BlendMode.srcIn),
            ),
            Gap(10),
          ],
        ),
      ),
    );
  }
}
