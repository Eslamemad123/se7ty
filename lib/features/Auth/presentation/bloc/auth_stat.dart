import 'package:se7ty/features/Auth/data/model/usertype.dart';

class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserTypeEnum userType;

  AuthSuccess(this.userType);
}

class ResisterSuccessState extends AuthState {}

class AuthFailure extends AuthState {
  final String errorMessage;
  AuthFailure(this.errorMessage);
}
