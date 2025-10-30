import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';

class Search extends StatelessWidget {
  Search({super.key});

  // ignore: empty_constructor_bodies

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientBloc, PatientState>(
      builder: (context, state) {
        TextEditingController _doctorName = context
            .read<PatientBloc>()
            .searchController;

        return Container(
          height: 55,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(25)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(.3),
                blurRadius: 15,
                offset: const Offset(5, 5),
              ),
            ],
          ),
          child: TextFormField(
            textInputAction: TextInputAction.search,
            controller: _doctorName,
            cursorColor: AppColors.primaryBlueColor,
            onTapOutside: (_) => FocusScope.of(context).unfocus(),
            decoration: InputDecoration(
              hintStyle: TextStyles.body,
              filled: true,
              hintText: 'ابحث عن دكتور',
              suffixIcon: Padding(
                padding: const EdgeInsets.only(left: 6.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlueColor.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: IconButton(
                    iconSize: 20,
                    splashRadius: 20,
                    color: Colors.white,
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      if (_doctorName.text.isNotEmpty) {
                        pushTo(
                          context: context,
                          route: Routes.doctorNameSearch,
                          extra: _doctorName.text,
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
            style: TextStyles.body,
            onFieldSubmitted: (String value) {
              if (_doctorName.text.isNotEmpty) {
                pushTo(
                  context: context,
                  route: Routes.doctorNameSearch,
                  extra: _doctorName.text,
                );
              }
            },
          ),
        );
      },
    );
  }
}
