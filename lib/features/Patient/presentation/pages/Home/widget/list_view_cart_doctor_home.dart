import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/features/Patient/data/model/cardHomeModel.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/card_docor_home.dart';

class listViewCartDoctorHome extends StatelessWidget {
  const listViewCartDoctorHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),

        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              pushTo(
                context: context,
                route: Routes.Doctorsspec,
                extra: cards[index].specialization,
              );
            },
            child: CardDocorSpecialty(cart: cards[index]),
          );
        },
        separatorBuilder: (context, index) {
          return Gap(15);
        },
        itemCount: cards.length,
      ),
    );
  }
}
