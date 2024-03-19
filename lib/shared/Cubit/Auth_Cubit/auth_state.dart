part of 'auth_cubit.dart';

@immutable
abstract class AuthState {}

class AuthInitial extends AuthState {}
class AppLodingSignUp extends AuthState {}
class AppSucssesSignUp extends AuthState
{
 final  AuthModle modle;

  AppSucssesSignUp({required this.modle});

}
class AppErrorSignUp extends AuthState
{
  final String err;

  AppErrorSignUp(this.err);
}
class AppLodingCreateUser extends AuthState {}
class AppSucssesCreateUser extends AuthState
{
  final AuthModle auth;

  AppSucssesCreateUser({required this.auth});

}
class AppErrorCreateUser extends AuthState
{
  final String err;

  AppErrorCreateUser(this.err);
}
class AppLodingSignIn extends AuthState {}
class AppSucssesSignIn  extends AuthState
{
  final AuthModle auth;

  AppSucssesSignIn ({required this.auth});

}
class AppErrorSignIn  extends AuthState
{
  final String err;

  AppErrorSignIn (this.err);
}

class AppLodingPasswordreset extends AuthState {}
class AppSucssesPasswordreset  extends AuthState
{
  final String auth;

  AppSucssesPasswordreset ({required this.auth});

}
class AppErrorPasswordreset  extends AuthState
{
  final String err;

  AppErrorPasswordreset (this.err);
}
class AppLodingImagePicker extends AuthState {}
class AppSucssesImagePicker  extends AuthState
{


}
class AppErrorImagePicker  extends AuthState
{
  final String err;

  AppErrorImagePicker (this.err);
}
class AppLodingUplodeImage extends AuthState {}
class AppSucssesUplodeImage  extends AuthState
{


}
class AppErrorUplodeImage  extends AuthState
{
  final String err;

  AppErrorUplodeImage (this.err);
}
class AppLodingcheckEmail extends AuthState {}

class AppSucssescheckEmail  extends AuthState
{


}
class AppErrorcheckEmail  extends AuthState
{
  final String err;

  AppErrorcheckEmail(this.err);
}
class AppStateChangeVisbilet extends AuthState {}

class AppLodingSignUplawyer extends AuthState {}
class AppSucssesSignUplawyer extends AuthState
{

  final LawyerModle auth;
  AppSucssesSignUplawyer({required this.auth});

}
class AppErrorSignUplawyer extends AuthState
{
  final String err;

  AppErrorSignUplawyer(this.err);
}
class AppLodingCreateUserlawyer extends AuthState {}
class AppSucssesCreateUserlawyer extends AuthState
{
  final AuthModle auth;

  AppSucssesCreateUserlawyer({required this.auth});

}
class AppErrorCreateUserlawyer extends AuthState
{
  final String err;

  AppErrorCreateUserlawyer(this.err);
}
class AppLodingImagePickerlawyer extends AuthState {}
class AppSucssesImagePickerlawyer  extends AuthState
{


}
class AppErrorImagePickerlawyer  extends AuthState
{
  final String err;

  AppErrorImagePickerlawyer (this.err);
}
class AppLodingUplodeImagelawyer extends AuthState {}
class AppSucssesUplodeImagelawyer  extends AuthState
{


}
class AppErrorUplodeImagelawyer  extends AuthState
{
  final String err;

  AppErrorUplodeImagelawyer (this.err);
}