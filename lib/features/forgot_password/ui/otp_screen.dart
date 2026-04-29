import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';
import 'reset_password_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  // 6 individual controllers + focus nodes
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  // ── Resend countdown ────────────────────────────────────────────────────────
  Timer? _timer;
  int _secondsLeft = 60;
  bool get _canResend => _secondsLeft == 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
    // Auto-focus first box
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _focusNodes[0].requestFocus());
  }

  void _startTimer() {
    _secondsLeft = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() {
        if (_secondsLeft > 0) {
          _secondsLeft--;
        } else {
          t.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  void _onDigitChanged(String value, int index) {
    if (value.length == 1 && index < 5) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgotPasswordCubit>();

    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordOtpVerified) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: cubit,
                child: const ResetPasswordScreen(),
              ),
            ),
          );
        } else if (state is ForgotPasswordOtpSent) {
          // Resend succeeded
          AppSnackBar.showSuccess(context, 'otp_resent'.tr());
          _startTimer();
          // Clear all boxes
          for (final c in _controllers) {
            c.clear();
          }
          _focusNodes[0].requestFocus();
          cubit.resetToInitial();
        } else if (state is ForgotPasswordFailure) {
          AppSnackBar.showError(context, state.message);
          cubit.resetToInitial();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.bgBase,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: BackButton(color: AppColors.textPrimary),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),

                // ── Icon ──────────────────────────────────────────────────
                Container(
                  width: 56.w,
                  height: 56.w,
                  decoration: BoxDecoration(
                    gradient: AppColors.cyanGradient,
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: AppColors.glowCyan,
                  ),
                  child: Icon(Icons.verified_user_outlined,
                      color: Colors.white, size: 28.sp),
                ).animate().fadeIn(delay: 100.ms).scale(),

                SizedBox(height: 24.h),

                // ── Title ─────────────────────────────────────────────────
                Text('enter_otp'.tr(), style: AppTextStyles.h2)
                    .animate()
                    .fadeIn(delay: 150.ms)
                    .slideY(begin: 0.2),

                SizedBox(height: 8.h),

                BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                  builder: (_, state) => Text(
                    'otp_sent_to'
                        .tr(args: [context.read<ForgotPasswordCubit>().email]),
                    style: AppTextStyles.bodyMedium
                        .copyWith(color: AppColors.textSecondary),
                  ),
                ).animate().fadeIn(delay: 200.ms),

                SizedBox(height: 36.h),

                // ── 6-digit OTP boxes ─────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    6,
                    (i) => _OtpBox(
                      controller: _controllers[i],
                      focusNode: _focusNodes[i],
                      onChanged: (v) => _onDigitChanged(v, i),
                    ),
                  ),
                ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.2),

                SizedBox(height: 32.h),

                // ── Verify button ─────────────────────────────────────────
                BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                  builder: (context, state) {
                    return AppButton(
                      text: 'verify_otp'.tr(),
                      isLoading: state is ForgotPasswordLoading,
                      onTap: _submit,
                    ).animate().fadeIn(delay: 300.ms);
                  },
                ),

                SizedBox(height: 20.h),

                // ── Resend with countdown ─────────────────────────────────
                BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                  builder: (context, state) {
                    return Center(
                      child: _canResend
                          ? TextButton(
                              onPressed: state is ForgotPasswordLoading
                                  ? null
                                  : () => context
                                      .read<ForgotPasswordCubit>()
                                      .resendOtp(),
                              child: Text('resend_otp'.tr(),
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  )),
                            )
                          : Text(
                              'resend_in'.tr(args: ['$_secondsLeft']),
                              style: AppTextStyles.bodyMedium
                                  .copyWith(color: AppColors.textSecondary),
                            ),
                    );
                  },
                ).animate().fadeIn(delay: 350.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_otp.length < 6) {
      AppSnackBar.showError(context, 'enter_all_digits'.tr());
      return;
    }
    context.read<ForgotPasswordCubit>().verifyOtp(_otp);
  }
}

// ─── Single digit input box ────────────────────────────────────────────────────

class _OtpBox extends StatelessWidget {
  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44.w,
      height: 52.h,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: AppTextStyles.h1.copyWith(
          color: AppColors.textPrimary,
          fontSize: 22.sp,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: AppColors.bgSurface,
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.border)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.border)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.primary, width: 2)),
        ),
        onChanged: onChanged,
      ),
    );
  }
}
