import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/core/extentions/dialog.dart';
import 'package:se7ty/core/services/firebase/firebaseProvider.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/data/model/bookingModel.dart';
import 'package:se7ty/features/Patient/presentation/pages/booking/item_card_booking.dart';

class ExpandableBookingItem extends StatefulWidget {
  const ExpandableBookingItem({super.key, required this.booking});

  final BookingModel booking;

  @override
  State<ExpandableBookingItem> createState() => _ExpandableBookingItemState();
}

class _ExpandableBookingItemState extends State<ExpandableBookingItem>
    with TickerProviderStateMixin {
  bool isExpanded = false;

  void toggleExpand() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    String today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    String tomorrow = DateFormat(
      'yyyy-MM-dd',
    ).format(DateTime.now().add(const Duration(days: 1)));
    log('fff ${today} hhhhhhhh  ${tomorrow}');
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: toggleExpand,
      child: Container(
        margin: const EdgeInsets.only(top: 15),
        decoration: BoxDecoration(
          color: AppColors.light,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            /// ===== Header =====
            Row(
              children: [
                const Gap(15),
                Text(
                  widget.booking.nameDoctor,
                  style: TextStyles.title.copyWith(fontSize: 20),
                ),
                const Spacer(),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColors.primaryBlueColor,
                ),
                const Gap(10),
              ],
            ),

            const Gap(10),

            /// ===== Date =====
            Row(
              children: [
                Expanded(
                  child: itemCardBooking(
                    icon: Icons.calendar_month,
                    text: widget.booking.date,
                  ),
                ),
                if (widget.booking.date == today) ...[
                  Text(
                    'اليوم',
                    style: TextStyles.title.copyWith(
                      fontSize: 20,
                      color: AppColors.green,
                    ),
                  ),
                  const Gap(30),
                ],
                if (widget.booking.date == tomorrow) ...[
                  Text(
                    'غدا',
                    style: TextStyles.title.copyWith(
                      fontSize: 20,
                      color: const Color.fromARGB(255, 241, 136, 24),
                    ),
                  ),
                  const Gap(40),
                ],
              ],
            ),

            const Gap(10),

            itemCardBooking(
              icon: Icons.access_time_sharp,
              text: widget.booking.hour,
            ),

            /// ===== Animated Part =====
            ClipRect(
              child: AnimatedSize(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: isExpanded
                    ? Column(
                        children: [
                          const Gap(10),
                          itemCardBooking(
                            icon: Icons.person,
                            text: widget.booking.name,
                          ),
                          const Gap(10),
                          itemCardBooking(
                            icon: Icons.location_pin,
                            text: widget.booking.locationDoctor,
                          ),
                          const Gap(10),
                          Padding(
                            padding: const EdgeInsets.all(15),
                            child: MainButton(
                              buttonText: 'الغاء الحجز',
                              onPressed: () {
                                try {
                                  FireStoreProvider.deleteBook(
                                    widget.booking.idBooking,
                                  );
                                } on Exception catch (e) {
                                  log(e.toString());
                                }
                                showMyDialog(
                                  context,
                                  'تم حذف الحجز بنجاح',
                                  type: DialogType.success,
                                );
                              },
                              buttomColor: AppColors.red,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
