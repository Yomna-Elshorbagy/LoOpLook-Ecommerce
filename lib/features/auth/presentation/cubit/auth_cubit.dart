import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/auth_service.dart';
import 'auth_state.dart';
//==> here i can mage all states
class AuthCubit extends Cubit<AuthState> {
  final AuthService service;
  //==> starts with initial state
  AuthCubit(this.service) : super(AuthInitial());

  //==> login
  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await service.login(email, password);
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  //==> signup
  Future<void> signUp(String name, String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await service.signup(name, email, password);
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
  //==> logout
  Future<void> signOut() async {
    emit(AuthLoading());
    try {
      await service.signOut();
      emit(AuthInitial()); //==> back to login state
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
