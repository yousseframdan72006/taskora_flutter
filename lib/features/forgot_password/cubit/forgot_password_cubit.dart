import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repo/forgot_password_repo.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordRepo _repo;

  ForgotPasswordCubit(this._repo) : super(const ForgotPasswordInitial());

  // ── Persisted values shared across the 3 steps ──────────────────────────────
  String email       = '';
  String verifiedOtp = '';

  // ── Step 1: Send OTP ─────────────────────────────────────────────────────────
  Future<void> sendOtp(String submittedEmail) async {
    emit(const ForgotPasswordLoading());
    final result = await _repo.sendOtp(submittedEmail);
    switch (result) {
      case ApiSuccess():
        email = submittedEmail;
        emit(const ForgotPasswordOtpSent());
      case ApiFailure(:final message):
        emit(ForgotPasswordFailure(message));
    }
  }

  /// Resend OTP using the already-stored email
  Future<void> resendOtp() => sendOtp(email);

  // ── Step 2: Verify OTP ───────────────────────────────────────────────────────
  Future<void> verifyOtp(String otp) async {
    emit(const ForgotPasswordLoading());
    final result = await _repo.verifyOtp(email: email, otp: otp);
    switch (result) {
      case ApiSuccess():
        verifiedOtp = otp;
        emit(const ForgotPasswordOtpVerified());
      case ApiFailure(:final message):
        emit(ForgotPasswordFailure(message));
    }
  }

  // ── Step 3: Reset Password ───────────────────────────────────────────────────
  Future<void> resetPassword({
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(const ForgotPasswordLoading());
    final result = await _repo.resetPassword(
      email                : email,
      otp                  : verifiedOtp,
      password             : password,
      passwordConfirmation : passwordConfirmation,
    );
    switch (result) {
      case ApiSuccess():
        emit(const ForgotPasswordResetSuccess());
      case ApiFailure(:final message):
        emit(ForgotPasswordFailure(message));
    }
  }

  /// Call after showing error to reset back to editable state
  void resetToInitial() => emit(const ForgotPasswordInitial());
}
