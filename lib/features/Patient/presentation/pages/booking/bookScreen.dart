import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';
import 'package:se7ty/features/Patient/presentation/pages/booking/expandable_booking_item.dart';

class Bookscreen extends StatelessWidget {
  const Bookscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PatientBloc()..add(GetBooksEvent()),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryBlueColor,
          leading: IconButton(
            onPressed: () => pop(context),
            icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
          ),
          centerTitle: true,
          title: Text('مواعيد الحجز', style: TextStyles.headline),
        ),
        body: BlocBuilder<PatientBloc, PatientState>(
          builder: (context, state) {
            final bloc = context.read<PatientBloc>();

            if (state is PatientLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (bloc.books.isEmpty) {
              return const Center(child: Text('لا يوجد حجوزات'));
            }

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: ListView.builder(
                itemCount: bloc.books.length,
                itemBuilder: (context, index) {
                  return ExpandableBookingItem(
                    booking: bloc.books[index],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
