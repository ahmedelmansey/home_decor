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

class UpdatePasswordScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback? onPasswordUpdated;

  const UpdatePasswordScreen({
    super.key,
    required this.formKey,
    required this.passwordController,
    required this.confirmPasswordController,
    this.onPasswordUpdated,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<EmailAuthBloc, EmailAuthState>(
      listener: (context, state) {
        if (state is PasswordUpdated) {
          if (onPasswordUpdated != null) {
            onPasswordUpdated!();
          } else {
            Navigator.of(context).popUntil((route) => route.isFirst);
          }
        }
      },
      child: Scaffold(
        appBar: AuthHeaderAppbar(title: 'Set Password'),
        backgroundColor: Color(0xFFFFFFFF),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 50),
                Text(
                  'change the password',
                  style: TextStyle(
                    color: Color(0xFF363130),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Create a new password for your account.',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF363130),
                  ),
                ),
                SizedBox(height: 24),
                CustomTextFormField(
                  controller: passwordController,
                  title: 'New Password',
                  hintText: 'Enter a new password',
                  validator: AppValidator.passwordValidator,
                ),
                SizedBox(height: 16),
                CustomTextFormField(
                  controller: confirmPasswordController,
                  title: 'Confirm Password',
                  hintText: 'Enter a Confirm password',
                  validator: (value) => AppValidator.confirmPasswordValidator(
                    value,
                    passwordController.text.trim(),
                  ),
                ),
                SizedBox(height: 20),
                BlocBuilder<EmailAuthBloc, EmailAuthState>(
                  builder: (context, state) {
                    if (state is EmailAuthError) {
                      return InlineStateMessage(
                        message: state.message,
                        isError: true,
                      );
                    }
                    if (state is PasswordUpdated) {
                      return const InlineStateMessage(
                        message: 'Password updated successfully',
                        isError: false,
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                SizedBox(height: 30),
                BlocBuilder<EmailAuthBloc, EmailAuthState>(
                  builder: (context, state) {
                    final isLoading = state is EmailAuthLoading;
                    return CustomElevatedButtonWidget(
                      title: isLoading ? 'Updating...' : 'Updated Password',
                      onPressed: isLoading
                          ? () {}
                          : () {
                              if (formKey.currentState?.validate() ?? false) {
                                context.read<EmailAuthBloc>().add(
                                  UpdatePasswordEvent(
                                    password: passwordController.text.trim(),
                                  ),
                                );
                              }
                            },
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

}
