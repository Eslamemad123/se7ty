import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';

class Bookscreen extends StatelessWidget {
  const Bookscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlueColor,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
        ),
        centerTitle: true,
        title: Text('مواعيد الحجز', style: TextStyles.headline),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Gap(15),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColors.light,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Gap(15),
                      Text(
                        'د.احمد ابراهيم',
                        style: TextStyles.title.copyWith(fontSize: 20),
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: AppColors.primaryBlueColor,
                        ),
                      ),
                      Gap(10),
                    ],
                  ),
                  Gap(10),
                  Row(
                    children: [
                      Expanded(
                        child: itemCardBooking(
                          icon: Icons.calendar_month,
                          text: '32-5-2023',
                        ),
                      ),

                      Text(
                        'اليوم',
                        style: TextStyles.title.copyWith(
                          fontSize: 20,
                          color: AppColors.green,
                        ),
                      ),
                      Gap(30),
                    ],
                  ),

                  Gap(10),

                  itemCardBooking(icon: Icons.access_time_sharp, text: '4:00'),
                  Gap(10),

                  itemCardBooking(
                    icon: Icons.person,
                    text: 'اسم المريض : محمد علي محمد احمد',
                  ),
                  Gap(10),

                  itemCardBooking(
                    icon: Icons.location_pin,
                    text: 'القاهرة -بنها -قليوبية -ش احمد علي 25',
                  ),
                  Gap(10),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: MainButton(
                      buttonText: 'الغاء الحجز',
                      onPressed: () {},
                      buttomColor: AppColors.red,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class itemCardBooking extends StatelessWidget {
  itemCardBooking({super.key, required this.icon, required this.text});
  IconData icon;
  String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Gap(15),
        Icon(icon, color: AppColors.primaryBlueColor),
        Gap(15),
        Expanded(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 3,
            style: TextStyles.body.copyWith(fontSize: 18),
          ),
        ),
      ],
    );
  }
}
