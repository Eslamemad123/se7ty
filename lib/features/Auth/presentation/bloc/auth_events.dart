import 'package:flutter/material.dart';
import 'package:se7ty/features/Auth/data/model/usertype.dart';

class AuthEvents {}

class LoginEvent extends AuthEvents {
  final UserTypeEnum userType;
  LoginEvent({required this.userType});
}

class SignupEvent extends AuthEvents {
  final UserTypeEnum userType;
  SignupEvent({required this.userType});
}

class DoctorUpdateEvent extends AuthEvents {}

class ImageUploadEvent extends AuthEvents {
  BuildContext context;
  ImageUploadEvent( this.context);
}

class SignInWithGoogleEvent extends AuthEvents {}
