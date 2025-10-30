import 'package:flutter/material.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';

Column workHours(AuthBloc bloc, BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'ساعات العمل من',
                    style: TextStyles.body.copyWith(
                      color: AppColors.darkGreyColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'الي',
                    style: TextStyles.body.copyWith(
                      color: AppColors.darkGreyColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      Row(
        children: [
          // ---------- Start Time ----------------
          Expanded(
            child: TextFormField(
              readOnly: true,
              controller: bloc.openHourController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'مطلوب';
                } else {
                  return null;
                }
              },
              decoration: InputDecoration(
                fillColor: AppColors.greyTextForm,
                filled: true,
                suffixIcon: IconButton(
                  onPressed: () async {
                    await StartTime(context, bloc);
                  },
                  icon: const Icon(
                    Icons.watch_later_outlined,
                    color: AppColors.primaryBlueColor,
                  ),
                ),

                hintText: '00:00',
              ),
            ),
          ),
          const SizedBox(width: 10),

          // ---------- End Time ----------------
          Expanded(
            child: TextFormField(
              readOnly: true,
              controller: bloc.closeHourController,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'مطلوب';
                } else {
                  return null;
                }
              },
              decoration: InputDecoration(
                fillColor: AppColors.greyTextForm,
                filled: true,
                suffixIcon: IconButton(
                  onPressed: () async {
                    await endTime(context, bloc);
                  },
                  icon: const Icon(
                    Icons.watch_later_outlined,
                    color: AppColors.primaryBlueColor,
                  ),
                ),
                hintText: '00:00',
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

Future<void> StartTime(BuildContext context, AuthBloc bloc) async {
   var startTime = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
  );
  bloc.openHourController.text = startTime!.hour.toString();
}

Future<void> endTime(BuildContext context, AuthBloc bloc) async {
  var endtime = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(
      DateTime.now().add(const Duration(hours: 1)),
    ),
  );
  bloc.closeHourController.text = endtime!.hour.toString();
}
