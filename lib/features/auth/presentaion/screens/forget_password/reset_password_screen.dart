import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/core/shared/app_validator.dart';
import 'package:home_decor/core/shared/auth_header_appBar.dart';
import 'package:home_decor/core/shared/custom_elevated_button_widget.dart';
import 'package:home_decor/core/shared/custom_text_form_field_widget.dart';
import 'package:home_decor/core/shared/inline_state_message.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_state.dart';

class ResetPasswordScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final ValueChanged<String>? onCodeSent;

  const ResetPasswordScreen({
    super.key,
    required this.formKey,
    required this.emailController,
    this.onCodeSent,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<EmailAuthBloc, EmailAuthState>(
      listener: (context, state) {
        if (state is PasswordResetOtpSent) {
          onCodeSent?.call(emailController.text.trim());
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        appBar: AuthHeaderAppbar(title: 'Forgot Password'),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(35, 50, 24, 10),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reset Password?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF363130),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Enter your email address and we will send you instructions to reset your password.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF363130),
                  ),
                ),
                const SizedBox(height: 70),
                CustomTextFormField(
                  controller: emailController,
                  title: 'Enter Your Email Address',
                  hintText: 'example@example.com',
                  validator: AppValidator.emailValidator,
                  textInputType: TextInputType.emailAddress,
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
                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: 22),
                BlocBuilder<EmailAuthBloc, EmailAuthState>(
                  builder: (context, state) {
                    final isLoading = state is EmailAuthLoading;
                    return Center(
                      child: CustomElevatedButtonWidget(
                        title: isLoading ? 'Sending...' : 'Next',
                        onPressed: isLoading
                            ? () {}
                            : () => _sendResetOtp(context),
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

  void _sendResetOtp(BuildContext context) {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    context.read<EmailAuthBloc>().add(
      SendPasswordRestOtpEvent(email: emailController.text.trim()),
    );
  }
}
