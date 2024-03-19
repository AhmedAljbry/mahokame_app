part of 'lawyer_auth_cubit.dart';

@immutable
abstract class LawyerAuthState {}

class LawyerAuthInitial extends LawyerAuthState {}
class AppLawyerLodingSignUp extends LawyerAuthState {}
class AppLawyerSucssesSignUp extends LawyerAuthState
{
  final LawyerModle lawyerModle;

  AppLawyerSucssesSignUp({required this.lawyerModle});

}
class AppLawyerErrorSignUp extends LawyerAuthState
{
  final String err;

  AppLawyerErrorSignUp(this.err);
}
class AppLawyerLodingCreateUser extends LawyerAuthState {}
class AppLawyerSucssesCreateUser extends LawyerAuthState
{
  final LawyerModle auth;

  AppLawyerSucssesCreateUser({required this.auth});

}
class AppLawyerErrorCreateUser extends LawyerAuthState
{
  final String err;

  AppLawyerErrorCreateUser(this.err);
}
class AppLawyerLodingSignIn extends LawyerAuthState {}
class AppLawyerSucssesSignIn  extends LawyerAuthState
{
  final LawyerModle auth;

  AppLawyerSucssesSignIn ({required this.auth});

}
class AppLawyerErrorSignIn  extends LawyerAuthState
{
  final String err;

  AppLawyerErrorSignIn (this.err);
}

class AppLawyerLodingPasswordreset extends LawyerAuthState {}
class AppLawyerSucssesPasswordreset  extends LawyerAuthState
{
  final String auth;

  AppLawyerSucssesPasswordreset ({required this.auth});

}
class AppLawyerErrorPasswordreset  extends LawyerAuthState
{
  final String err;

  AppLawyerErrorPasswordreset (this.err);
}