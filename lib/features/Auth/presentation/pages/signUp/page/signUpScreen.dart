import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/components/inputs/main_text_form_field.dart';
import 'package:se7ty/core/extentions/dialog.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/usertype.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_events.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_stat.dart';

class SignUpscreen extends StatefulWidget {
  const SignUpscreen({super.key, required this.userType});
  final UserTypeEnum userType;

  @override
  State<SignUpscreen> createState() => _SignUpscreenState();
}

class _SignUpscreenState extends State<SignUpscreen> {
  @override
  Widget build(BuildContext context) {
    String handleUserType() {
      return widget.userType == UserTypeEnum.doctor ? 'دكتور' : 'مريض';
    }

    var bloc = context.read<AuthBloc>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: const BackButton(color: AppColors.primaryBlueColor),
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            showLoadingDialog(context);
          } else if (state is AuthSuccess) {
            pop(context);
            if (state.userType == UserTypeEnum.doctor) {
             pushAndRemoveUntil(context: context, route: Routes.DoctorEnterDeails);
            } else {
              pushAndRemoveUntil(context: context, route: Routes.Main_patient);
            }
          } else if (state is AuthFailure) {
            pop(context);
            showMyDialog(context, state.errorMessage);
          }
        },
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: bloc.formKey,
              child: Padding(
                padding: const EdgeInsets.only(right: 16, left: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(AppAssets.logo, height: 200),
                    const SizedBox(height: 20),
                    Text(
                      'سجل دخول الان كـ "${handleUserType()}"',
                      style: TextStyles.title,
                    ),
                    const SizedBox(height: 30),

                    MainTextFormField(
                      ispassword: false,
                      label: 'الاسم',
                      controller: bloc.nameController,
                      colorFill: AppColors.greyTextForm,
                      validator: (value) {
                        if (value!.isEmpty) return 'من فضلك ادخل الاسم';
                        return null;
                      },
                      prefixIcon: AppAssets.patient,
                    ),
                    const SizedBox(height: 30),
                    MainTextFormField(
                      ispassword: false,
                      label: 'ايميل',
                      controller: bloc.emailController,
                      colorFill: AppColors.greyTextForm,
                      validator: (value) {
                        if (value!.isEmpty) return 'من فضلك ادخل الايميل';
                        return null;
                      },
                      prefixIcon: AppAssets.emailSVG,
                    ),
                    const SizedBox(height: 25.0),
                    MainTextFormField(
                      ispassword: true,
                      label: 'كلمة السر',
                      controller: bloc.passwordController,
                      colorFill: AppColors.greyTextForm,
                      validator: (value) {
                        if (value!.isEmpty) return 'من فضلك ادخل كلمة السر';
                        return null;
                      },
                      prefixIcon: AppAssets.lockSVG,
                    ),

                    Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsetsDirectional.only(
                        top: 10,
                        start: 10,
                      ),
                      child: Text('نسيت كلمة السر ؟', style: TextStyles.small),
                    ),
                    const Gap(20),
                    MainButton(
                      onPressed: () async {
                        if (bloc.formKey.currentState!.validate()) {
                          bloc.add(SignupEvent(userType: widget.userType));

                          // bloc.add(LoginEvent(userType: widget.userType));
                        }
                      },
                      buttonText: "انشاء حساب ",
                    ),
                    const Gap(20),
                    MainButton(
                      buttomColor: AppColors.greyTextForm,
                      borderColor: AppColors.primaryBlueColor,
                      textColor: AppColors.primaryBlueColor,
                      onPressed: () async {
                        bloc.add(SignInWithGoogleEvent());
                      },
                      buttonText: "  المتابعة بواسطة جوجل",
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'لديك حساب بالفعل ؟',
                            style: TextStyles.body.copyWith(
                              color: AppColors.darkGreyColor,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              pushWithReplacment(
                                context: context,
                                route: Routes.login,
                                extra: widget.userType,
                              );
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: AppColors.whiteColor,
                            ),
                            child: Text(
                              'سجل الان',
                              style: TextStyles.body.copyWith(
                                color: AppColors.primaryBlueColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
