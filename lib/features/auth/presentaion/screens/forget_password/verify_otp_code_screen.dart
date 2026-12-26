import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/core/shared/app_validator.dart';
import 'package:home_decor/core/shared/auth_header_appBar.dart';
import 'package:home_decor/core/shared/custom_elevated_button_widget.dart';
import 'package:home_decor/core/shared/inline_state_message.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_state.dart';
import 'package:pinput/pinput.dart';

class VerifyOtpCodeScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController otpController;
  final String email;
  final VoidCallback? onVerified;

  const VerifyOtpCodeScreen({
    super.key,
    required this.email,
    required this.formKey,
    required this.otpController,
    this.onVerified,
  });

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 50,
      height: 56,
      textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF0E6),
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF0E6),
        border: Border.all(color: const Color(0xFFCC7861), width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: const Color(0xFFFAF0E6),
        border: Border.all(color: Colors.red),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return BlocListener<EmailAuthBloc, EmailAuthState>(
      listener: (context, state) {
        if (state is PasswordResetOtpVerify) {
          onVerified?.call();
        }
      },
      child: Scaffold(
        appBar: AuthHeaderAppbar(title: 'VerifyOTP Code?'),
        backgroundColor: const Color(0xFFFFFFFF),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 50),
                Text(
                  'Enter the 6-digit code sent to $email',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF676767),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 24),
                Pinput(
                  length: 6,
                  controller: otpController,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  errorPinTheme: errorPinTheme,
                  onCompleted: (_) => _verifyOtp(context),
                  validator: AppValidator.verifyOtpCodeValidator,
                ),
                const SizedBox(height: 18),
                BlocBuilder<EmailAuthBloc, EmailAuthState>(
                  builder: (context, state) {
                    if (state is EmailAuthError) {
                      return InlineStateMessage(
                        message: state.message,
                        isError: true,
                      );
                    }
                    if (state is PasswordResetOtpSent) {
                      return InlineStateMessage(
                        message: state.message,
                        isError: false,
                      );
                    }
                    if (state is PasswordResetOtpVerify) {
                      return const InlineStateMessage(
                        message: 'Code verified successfully',
                        isError: false,
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: 20),
                BlocBuilder<EmailAuthBloc, EmailAuthState>(
                  builder: (context, state) {
                    final isLoading = state is EmailAuthLoading;
                    return CustomElevatedButtonWidget(
                      title: isLoading ? 'Verifying...' : 'Verify Code',
                      onPressed: isLoading ? () {} : () => _verifyOtp(context),
                    );
                  },
                ),
                const SizedBox(height: 16),
                BlocBuilder<EmailAuthBloc, EmailAuthState>(
                  builder: (context, state) {
                    final isLoading = state is EmailAuthLoading;
                    return TextButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              context.read<EmailAuthBloc>().add(
                                SendPasswordRestOtpEvent(email: email),
                              );
                            },
                      child: const Text(
                        'Resend Code',
                        style: TextStyle(
                          color: Color(0xFFF83758),
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _verifyOtp(BuildContext context) {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    context.read<EmailAuthBloc>().add(
      VerifyPasswordRestOtpEvent(email: email, otp: otpController.text.trim()),
    );
  }
}
