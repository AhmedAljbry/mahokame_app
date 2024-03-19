import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mohakma_app/Modle/Auth/LawyerModle.dart';

part 'lawyer_auth_state.dart';

class LawyerAuthCubit extends Cubit<LawyerAuthState> {
  LawyerAuthCubit() : super(LawyerAuthInitial());
}
