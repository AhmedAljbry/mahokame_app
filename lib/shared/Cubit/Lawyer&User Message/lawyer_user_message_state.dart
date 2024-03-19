part of 'lawyer_user_message_cubit.dart';

@immutable
abstract class LawyerUserMessageState {}

class LawyerUserMessageInitial extends LawyerUserMessageState {}


class AppSetLodingCallLawyerState extends LawyerUserMessageState {}
class AppSetCallLawyerSuccessState extends LawyerUserMessageState {}
class AppSetErrorCallLawyerState extends LawyerUserMessageState
{
  final err;
  AppSetErrorCallLawyerState(this.err);
}
class AppUplodeLodingChatemessageState extends LawyerUserMessageState {}
class AppUplodeChatemessageSuccessState extends LawyerUserMessageState {}
class AppUplodeErrorChatemessageState extends LawyerUserMessageState
{
  final err;
  AppUplodeErrorChatemessageState(this.err);
}
class AppGetLodingChatemessageState extends LawyerUserMessageState {}
class AppGeteChatemessageSuccessState extends LawyerUserMessageState {}
class AppGetErrorChatemessageState extends LawyerUserMessageState
{
  final err;
  AppGetErrorChatemessageState(this.err);
}

//Imagechatmessagestate
class AppUplodeLodingImageChatemessageState extends LawyerUserMessageState {}
class AppUplodeImageChatemessageSuccessState extends LawyerUserMessageState {}
class AppUplodeImageErrorChatemessageState extends LawyerUserMessageState
{
  final err;
  AppUplodeImageErrorChatemessageState(this.err);
}
class AppGetLodingImageChatemessageState extends LawyerUserMessageState {}
class AppGeteChateImagemessageSuccessState extends LawyerUserMessageState {}
class AppGetErrorImageChatemessageState extends LawyerUserMessageState
{
  final err;
  AppGetErrorImageChatemessageState(this.err);
}
class Appdeletimage extends LawyerUserMessageState {}
class AppLodingFilePickerIniv extends LawyerUserMessageState {}
class AppSusccsesFilePickerIniv extends LawyerUserMessageState
{
}
class AppErrorFilePicker extends LawyerUserMessageState
{
  final String err;

  AppErrorFilePicker({required this.err});
}
class AppchingiswitchIniv extends LawyerUserMessageState{}

class AppLodingGetlawyer extends LawyerUserMessageState {}
class AppSusccsesGetlawyer extends LawyerUserMessageState
{
}
class AppErrorGetlawyer extends LawyerUserMessageState
{
  final String err;

  AppErrorGetlawyer({required this.err});
}
class AppLodingSetMessageUser extends LawyerUserMessageState {}
class AppSusccsesSetMessageUser extends LawyerUserMessageState
{
}
class AppErrorSetMessageUser extends LawyerUserMessageState
{
  final String err;

  AppErrorSetMessageUser({required this.err});
}
class AppLodingSetMessageLawyer extends LawyerUserMessageState {}
class AppSusccsesSetMessageLawyer extends LawyerUserMessageState
{
}
class AppErrorSetMessageLawyer  extends LawyerUserMessageState
{
  final String err;

  AppErrorSetMessageLawyer ({required this.err});
}
class AppLodingGetMessageUser extends LawyerUserMessageState {}
class AppSusccsesGetMessageUser extends LawyerUserMessageState
{
}
class AppErrorGetMessageUser extends LawyerUserMessageState
{
  final String err;

  AppErrorGetMessageUser({required this.err});
}
class AppLodingChingmeessage extends LawyerUserMessageState {}
class AppSusccsesChingmeessage extends LawyerUserMessageState
{
}
class AppErrorChingmeessage extends LawyerUserMessageState
{
  final String err;

  AppErrorChingmeessage({required this.err});
}
class AppLodingSetIniv extends LawyerUserMessageState {}
class AppSusccsesSetIniv extends LawyerUserMessageState
{
}
class AppErrorSetIniv extends LawyerUserMessageState
{
  final String err;

  AppErrorSetIniv({required this.err});
}
class AppLodingUplodeIniv extends LawyerUserMessageState {}
class AppSusccsesUplodeIniv extends LawyerUserMessageState
{
}
class AppErrorUplodeIniv extends LawyerUserMessageState
{
  final String err;

  AppErrorUplodeIniv({required this.err});
}
class AppLodingSetComp_Invi extends LawyerUserMessageState {}
class AppSusccsesSetComp_Invi extends LawyerUserMessageState
{
}
class AppErrorSetComp_Invi extends LawyerUserMessageState
{
  final String err;

  AppErrorSetComp_Invi({required this.err});
}

class AppLodingGetComp_Invi extends LawyerUserMessageState {}
class AppSusccsesGetComp_Invi extends LawyerUserMessageState
{
}
class AppErrorGetComp_Invi extends LawyerUserMessageState
{
  final String err;

  AppErrorGetComp_Invi({required this.err});
}
class AppLodingSetComp extends LawyerUserMessageState {}
class AppSusccsesSetComp extends LawyerUserMessageState
{
}
class AppErrorSetComp extends LawyerUserMessageState
{
  final String err;

  AppErrorSetComp({required this.err});
}
