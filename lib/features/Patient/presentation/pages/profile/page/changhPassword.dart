import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/components/inputs/main_text_form_field.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';

class Changhpassword extends StatelessWidget {
  const Changhpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تغيير كلمة السر'),
        backgroundColor: AppColors.primaryBlueColor,
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.whiteColor),
        ),
      ),
      body: BlocBuilder<PatientBloc, PatientState>(
        builder: (context, state) {
          var bloc = context.read<PatientBloc>();
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Form(
                key: bloc.formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MainTextFormField(
                      ispassword: true,
                      label: 'كلمة السر الجديدة',
                      controller: bloc.newpasswordController,
                      colorFill: AppColors.greyTextForm,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'من فضلك ادخل كلمة السر';
                        } else if (bloc.newpasswordController.text.length < 8) {
                          return 'كلمة السر ضعيفة للغاية';
                        }

                        return null;
                      },
                      prefixIcon: AppAssets.lockSVG,
                    ),
                    const SizedBox(height: 25.0),
                    MainTextFormField(
                      ispassword: true,
                      label: ' تأكيد كلمة السر ',
                      controller: bloc.confirmNewpasswordController,
                      colorFill: AppColors.greyTextForm,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'من فضلك ادخل كلمة السر';
                        } else if (bloc.newpasswordController.text !=
                            bloc.confirmNewpasswordController.text) {
                          return 'كلمة السر غير مماثلة لتاكيد كلمة السر';
                        }
                        return null;
                      },
                      prefixIcon: AppAssets.lockSVG,
                    ),
                    Gap(30),
                    MainButton(
                      onPressed: () async {
                        if (bloc.formKey.currentState!.validate()) {
                          bloc.add(PatientUpdatePasswordEvent(context));
                        }
                        if (state is PatientSuccessState) {
                          pop(context);
                        }
                      },
                      buttonText: "تغيير كلمة السر ",
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
