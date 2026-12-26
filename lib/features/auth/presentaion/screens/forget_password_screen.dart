import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/core/auth/di/injection_container.dart';
import 'package:home_decor/core/enums/forget_password_step.dart';
import 'package:home_decor/core/shared/inline_state_message.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_state.dart';
import 'package:home_decor/features/auth/presentaion/screens/forget_password/reset_password_screen.dart';
import 'package:home_decor/features/auth/presentaion/screens/forget_password/update_password_screen.dart';
import 'package:home_decor/features/auth/presentaion/screens/forget_password/verify_otp_code_screen.dart';

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<EmailAuthBloc>(),
      child: ForgetPasswordScreen(),
    );
  }
}

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  ForgetPasswordStep _currentStep = ForgetPasswordStep.email;
  String _email = '';
  EmailAuthState? _statusState;

  final _emailFormKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: BlocConsumer<EmailAuthBloc, EmailAuthState>(
        listener: (context, state) {
          if (state is EmailAuthError ||
              state is PasswordResetOtpSent ||
              state is PasswordResetOtpVerify ||
              state is PasswordUpdated) {
            setState(() {
              _statusState = state;
            });
          }
          if (state is PasswordResetOtpSent) {
            if (_currentStep == ForgetPasswordStep.email) {
              setState(() {
                _email = _emailController.text.trim();
                _currentStep = ForgetPasswordStep.otp;
              });
            }
          } else if (state is PasswordResetOtpVerify) {
            setState(() {
              _currentStep = ForgetPasswordStep.newPassword;
            });
          } else if (state is PasswordUpdated) {
            Future.delayed(Duration(milliseconds: 900), () {
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            });
          }
        },
        builder: (context, state) {
          final isLoading = state is EmailAuthLoading;
          return Stack(
            children: [
              Column(
                children: [
                  Expanded(child: _buildCurrentStep()),
                  if (_statusState != null) _buildStatusBanner(_statusState!),
                ],
              ),
              if (isLoading)
                Container(
                  color: Colors.black.withValues(alpha: 0.15),
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatusBanner(EmailAuthState state) {
    if (state is EmailAuthError) {
      return Padding(
        padding: EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: InlineStateMessage(message: state.message, isError: true),
      );
    }
    if (state is PasswordResetOtpSent) {
      return Padding(
        padding: EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: InlineStateMessage(message: state.message, isError: false),
      );
    }
    if (state is PasswordResetOtpVerify) {
      return Padding(
        padding: EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: InlineStateMessage(
          message: 'Code verified successfully',
          isError: false,
        ),
      );
    }
    if (state is PasswordUpdated) {
      return Padding(
        padding: EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: InlineStateMessage(
          message: 'Password updated successfully',
          isError: false,
        ),
      );
    }
    return SizedBox.shrink();
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case ForgetPasswordStep.email:
        return ResetPasswordScreen(
          formKey: _emailFormKey,
          emailController: _emailController,
        );
      case ForgetPasswordStep.otp:
        return VerifyOtpCodeScreen(
          formKey: _otpFormKey,
          otpController: _otpController,
          email: _email,
        );
      case ForgetPasswordStep.newPassword:
        return UpdatePasswordScreen(
          formKey: _passwordFormKey,
          passwordController: _passwordController,
          confirmPasswordController: _confirmPasswordController,
        );
    }
  }
}
