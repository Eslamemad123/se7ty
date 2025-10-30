
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';
import 'package:se7ty/features/Patient/presentation/pages/search/list_doctor_search.dart';

class searchScreen extends StatefulWidget {
  const searchScreen({super.key});

  @override
  State<searchScreen> createState() => _searchScreenState();
}

class _searchScreenState extends State<searchScreen> {
  late PatientBloc bloc;
  @override
  void initState() {
    bloc = context.read<PatientBloc>();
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
        title: Text(' البحث عن دكتور', style: TextStyles.headline),
      ),
      body: BlocBuilder<PatientBloc, PatientState>(
        builder: (context, state) {
          TextEditingController _doctorName = bloc.searchController;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 15,
                  left: 15,
                  right: 15,
                  bottom: 20,
                ),
                child: TextFormField(
                  textInputAction: TextInputAction.search,
                  controller: _doctorName,
                  cursorColor: AppColors.primaryBlueColor,
                  onTapOutside: (_) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    fillColor: AppColors.light,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    hintStyle: TextStyles.body,
                    filled: true,
                    hintText: 'ابحث عن دكتور',
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(left: 6.0),
                      child: IconButton(
                        iconSize: 20,
                        splashRadius: 30,
                        color: AppColors.primaryBlueColor,
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          if (_doctorName.text.isNotEmpty) {
                            bloc.add(SearchForDoctorEvent(_doctorName.text));
                          }
                        },
                      ),
                    ),
                  ),
                  style: TextStyles.body,
                  onFieldSubmitted: (String value) {
                    if (_doctorName.text.isNotEmpty) {
                      bloc.add(SearchForDoctorEvent(_doctorName.text));
                    }
                  },
                ),
              ),
              if (state is PatientLoadingState) CircularProgressIndicator(),
              if (state is SearchForDoctorState)
                Expanded(child: ListDoctorSearch(doctor: bloc.doctorsSearch)),
            ],
          );
        },
      ),
    );
  }
}
