import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ty/core/extentions/dialog.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/colors.dart' show AppColors;
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';
import 'package:se7ty/features/Patient/presentation/pages/search/list_doctor_search.dart';

class DoctorNameSearch extends StatefulWidget {
  DoctorNameSearch({super.key, required this.doctorName});
  String doctorName;

  @override
  State<DoctorNameSearch> createState() => _DoctorNameSearchState();
}

class _DoctorNameSearchState extends State<DoctorNameSearch> {
  List<DoctorModel> doctor = [];
  @override
  void initState() {
    Future.microtask(() {
      context.read<PatientBloc>().add(SearchForDoctorEvent(widget.doctorName));
    });
    super.initState();
  }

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
        title: Text(
          '${widget.doctorName} البحث عن',
          style: TextStyles.headline,
        ),
      ),
      body: BlocListener<PatientBloc, PatientState>(
        listener: (context, state) {
          if (state is PatientLoadingState) {
            return showLoadingDialog(context);
          } else if (state is SearchForDoctorState) {
            pop(context);
            setState(() {
              doctor = context.read<PatientBloc>().doctorsSearch;
            });
          }
        },
        child: ListDoctorSearch(doctor: doctor),
      ),
    );
  }
}
