import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/services/local/local_helper.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';

class SettingPatientScreen extends StatelessWidget {
  const SettingPatientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlueColor,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text('الاعدادات '),
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.whiteColor),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Gap(20),
            CardSeeting(
              icon: Icons.person,
              onTap: () {
                pushTo(context: context, route: Routes.editProfile);
              },
              text: 'اعدادات الحساب',
            ),
            CardSeeting(
              icon: Icons.security,
              onTap: () {
                pushTo(context: context, route: Routes.changhpassword);
              },
              text: 'كلمة السر',
            ),
            CardSeeting(
              icon: Icons.notifications_active,
              onTap: () {},
              text: 'الاشعارات',
            ),
            CardSeeting(
              icon: Icons.error_outline,
              onTap: () {},
              text: 'الخصوصية',
            ),
            CardSeeting(
              icon: Icons.question_mark_sharp,
              onTap: () {},
              text: 'المساعدة والدعم',
            ),
            CardSeeting(
              icon: Icons.person_add_alt_rounded,
              onTap: () {},
              text: 'دعوة صديق',
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: MainButton(
            buttonText: 'تسجيل الخروج ',
            onPressed: () async {
              try {
                log('log out --> ${FirebaseAuth.instance.currentUser!.uid}');
                await FirebaseAuth.instance.signOut();
              } on Exception catch (e) {
                log(e.toString());
                return;
              }
              LocalHelper.remove(LocalHelper.kUserId);

              pushAndRemoveUntil(context: context, route: Routes.welcom);
            },
            buttomColor: AppColors.red,
          ),
        ),
      ),
    );
  }
}

class CardSeeting extends StatelessWidget {
  CardSeeting({
    super.key,
    required this.text,
    required this.onTap,
    required this.icon,
  });
  void Function()? onTap;
  String text;
  IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.light,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Padding(padding: const EdgeInsets.all(8.0), child: Icon(icon)),
                Text(text, style: TextStyles.title),
                Spacer(),
                Icon(Icons.arrow_forward_ios),
                Gap(10),
              ],
            ),
          ),
        ),
        Gap(15),
      ],
    );
  }
}
