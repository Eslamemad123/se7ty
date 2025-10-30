import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';

// ignore: must_be_immutable
class image extends StatefulWidget {
  image({super.key, required this.bloc});
  AuthBloc bloc;

  @override
  State<image> createState() => _imageState();
}

class _imageState extends State<image> {
  final ImagePicker picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        GestureDetector(
          onTap: () async {
            showModalBottomSheet(
              isDismissible: true,
              isScrollControlled: true,
              context: context,
              builder: (context) {
                return Container(
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: MainButton(
                          buttonText: 'From Camera',
                          onPressed: () async {
                            await pickImage(true);
                            pop(context);
                          },
                        ),
                      ),
                      Gap(20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: MainButton(
                          buttonText: 'From Gallary',
                          onPressed: () async {
                            await pickImage(false);
                            pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
            //  await _pickImage();
          },
          child: CircleAvatar(
            radius: 50,
            // backgroundColor: AppColors.lightBg,
            child: CircleAvatar(
              radius: 60,
              backgroundImage: (widget.bloc.imagePath != null)
                  ? FileImage(File(widget.bloc.imagePath!))
                  : const AssetImage(AppAssets.logo),
            ),
          ),
        ),
        CircleAvatar(
          radius: 15,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          child: SvgPicture.asset(
            AppAssets.cameraSVG,
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(
              AppColors.primaryBlueColor,
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> pickImage(bool isCamera) async {
    final pickedFile = await ImagePicker().pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        widget.bloc.file = File(pickedFile.path);
        widget.bloc.imagePath = pickedFile.path;
      });
    }
  }
}
