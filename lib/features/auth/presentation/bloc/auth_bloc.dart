import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../../domain/usecases/login_usecase.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;

  AuthBloc(this.loginUseCase) : super(AuthInitial()) {

    /// LOGIN
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await loginUseCase(event.email, event.password);
        emit(AuthSuccess(user));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });


    on<SendOtpEvent>((event, emit) async {
      emit(AuthLoading());

      try {
        /// 🔁 Call your API / Firebase here
        await Future.delayed(const Duration(seconds: 2));

        /// ⚠️ Better: use specific state instead of AuthSuccess
        emit(OtpSent(event.phone));

      } catch (e) {
        emit(AuthError("Failed to send OTP"));
      }
    });
  }
}