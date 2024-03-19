part of 'comp_cubit.dart';

@immutable
abstract class CompState {}

class CompInitial extends CompState {}
class AppChingeComp extends CompState {}
class AppLodingGetUser extends CompState {}
class AppSusccsesGetUser extends CompState {}
class AppErrorGetUser extends CompState
{
  final String err;

  AppErrorGetUser({required this.err});
}

class AppLodingSetComp_Invi extends CompState {}
class AppSusccsesSetComp_Invi extends CompState
{
}
class AppErrorSetComp_Invi extends CompState
{
  final String err;

  AppErrorSetComp_Invi({required this.err});
}

class AppLodingGetComp_Invi extends CompState {}
class AppSusccsesGetComp_Invi extends CompState
{
}
class AppErrorGetComp_Invi extends CompState
{
  final String err;

  AppErrorGetComp_Invi({required this.err});
}
class AppLodingSetComp extends CompState {}
class AppSusccsesSetComp extends CompState
{
}
class AppErrorSetComp extends CompState
{
  final String err;

  AppErrorSetComp({required this.err});
}
class AppLodingSetIniv extends CompState {}
class AppSusccsesSetIniv extends CompState
{
}
class AppErrorSetIniv extends CompState
{
  final String err;

  AppErrorSetIniv({required this.err});
}
class AppLodingUplodeIniv extends CompState {}
class AppSusccsesUplodeIniv extends CompState
{
}
class AppErrorUplodeIniv extends CompState
{
  final String err;

  AppErrorUplodeIniv({required this.err});
}
class AppLodingFilePickerIniv extends CompState {}
class AppSusccsesFilePickerIniv extends CompState
{
}
class AppErrorFilePicker extends CompState
{
  final String err;

  AppErrorFilePicker({required this.err});
}
class AppchingiswitchIniv extends CompState{}

class AppLodingGetlawyer extends CompState {}
class AppSusccsesGetlawyer extends CompState
{
}
class AppErrorGetlawyer extends CompState
{
  final String err;

  AppErrorGetlawyer({required this.err});
}
class AppchingShowdisc extends CompState{}