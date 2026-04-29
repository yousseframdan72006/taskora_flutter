sealed class ForgotPasswordState {
  const ForgotPasswordState();
}

final class ForgotPasswordInitial extends ForgotPasswordState {
  const ForgotPasswordInitial();
}

final class ForgotPasswordLoading extends ForgotPasswordState {
  const ForgotPasswordLoading();
}

/// Step 1 ✅ — OTP sent; navigate to OTP screen
final class ForgotPasswordOtpSent extends ForgotPasswordState {
  const ForgotPasswordOtpSent();
}

/// Step 2 ✅ — OTP verified; navigate to reset-password screen
final class ForgotPasswordOtpVerified extends ForgotPasswordState {
  const ForgotPasswordOtpVerified();
}

/// Step 3 ✅ — Password reset; navigate back to login
final class ForgotPasswordResetSuccess extends ForgotPasswordState {
  const ForgotPasswordResetSuccess();
}

final class ForgotPasswordFailure extends ForgotPasswordState {
  final String message;
  const ForgotPasswordFailure(this.message);
}
