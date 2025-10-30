import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/core/extentions/dialog.dart';
import 'package:se7ty/core/extentions/image_upload.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/specialization.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_events.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_stat.dart';
import 'package:se7ty/features/Auth/presentation/pages/doctorDetails/widget/__phonr_number.dart';
import 'package:se7ty/features/Auth/presentation/pages/doctorDetails/widget/address.dart';
import 'package:se7ty/features/Auth/presentation/pages/doctorDetails/widget/image.dart';
import 'package:se7ty/features/Auth/presentation/pages/doctorDetails/widget/introduction.dart';
import 'package:se7ty/features/Auth/presentation/pages/doctorDetails/widget/work_hours.dart';

// Database , Cloud

//* to upload image to firestore
// 1) upload image to storage (Firebase Storage / Supabase storage / Cloudinary)
// 2) get image url from storage
// 3) update image url in firestore

// doctors/729348014014912.png

// uploadImageToFirebaseStorage(File image, String imageName) async {
//   try {
//     Reference ref = FirebaseStorage.instanceFor(
//       bucket: 'gs://easy-doc-e56b4.appspot.com',
//     ).ref().child('test/${FirebaseAuth.instance.currentUser!.uid}');

//     SettableMetadata metadata = SettableMetadata(contentType: 'image/jpeg');
//     await ref.putFile(image, metadata);
//     String url = await ref.getDownloadURL();
//     log(url);
//     return url;
//   } on Exception catch (e) {
//     log(e.toString());
//   }
// }
class DoctorEnterDetails extends StatefulWidget {
  const DoctorEnterDetails({super.key});

  @override
  State<DoctorEnterDetails> createState() => _DoctorEnterDetailsState();
}

class _DoctorEnterDetailsState extends State<DoctorEnterDetails> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AuthBloc>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('إكمال عملية التسجيل'),
        backgroundColor: AppColors.primaryBlueColor,
        automaticallyImplyLeading: false,
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            log('loading');
            showLoadingDialog(context);
          } else if (state is ResisterSuccessState) {
            pop(context);
            log('suc');
            pushAndRemoveUntil(
              context: context,
              route: Routes.HomeScreenDoctor,
            );
          } else if (state is AuthFailure) {
            pop(context);
            showMyDialog(context, state.errorMessage);
            log('fail');
          }
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Form(
                  key: bloc.formKey,
                  child: Column(
                    children: [
                      image(bloc: bloc),
                      Specialization(bloc),
                      Introduction(bloc: bloc),
                      Address(bloc: bloc),
                      workHours(bloc, context),
                      PhoneNumber(bloc: bloc),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.only(top: 25.0),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: MainButton(
            onPressed: () async {
              if (bloc.file != null) {
                showLoadingDialog(context);
                bloc.imagePath =
                    await uploadImageToCloudinary(
                      bloc.file!,
                      "dislsl3sa",
                      "se77ty",
                      context,
                    ) ??
                    '';
                pop(context);

                bloc.add(DoctorUpdateEvent());
              } else {
                showMyDialog(context, 'من فضلك قم باختيار صورة الصفحة الشخصية');
              }
            },
            buttonText: "التسجيل",
          ),
        ),
      ),
    );
  }

  Column Specialization(AuthBloc bloc) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
          child: Row(
            children: [
              Text(
                'التخصص',
                style: TextStyles.body.copyWith(color: AppColors.darkGreyColor),
              ),
            ],
          ),
        ),
        // التخصص---------------
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.greyTextForm,
            borderRadius: BorderRadius.circular(20),
          ),
          child: DropdownButton<String?>(
            isExpanded: true,
            iconEnabledColor: AppColors.primaryBlueColor,
            hint: Text(
              'اختر التخصص',
              style: TextStyles.body.copyWith(color: AppColors.greyColor),
            ),
            items: [
              for (var specialization in specializations)
                DropdownMenuItem(
                  child: Text(specialization),
                  value: specialization,
                ),
            ],
            value: bloc.specialization,

            onChanged: (value) {
              if (value != null || value!.isNotEmpty) {
                setState(() {
                  bloc.specialization = value;
                });
              }
            },
            icon: Icon(
              Icons.expand_circle_down_outlined,
              color: AppColors.primaryBlueColor,
            ),
          ),
        ),
        const Gap(10),
      ],
    );
  }
}
