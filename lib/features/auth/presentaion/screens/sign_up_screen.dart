import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_decor/core/auth/di/injection_container.dart';
import 'package:home_decor/core/shared/app_validator.dart';
import 'package:home_decor/core/shared/auth_header_appBar.dart';
import 'package:home_decor/core/shared/custom_elevated_button_widget.dart';
import 'package:home_decor/core/shared/custom_text_form_field_widget.dart';
import 'package:home_decor/core/shared/inline_state_message.dart';
import 'package:home_decor/core/shared/social_circle_button.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/email_bloc/email_auth_state.dart';
import 'package:home_decor/features/auth/presentaion/bloc/social_bloc/social_auth_bloc.dart';
import 'package:home_decor/features/auth/presentaion/bloc/social_bloc/social_auth_event.dart';
import 'package:home_decor/features/auth/presentaion/bloc/social_bloc/social_auth_state.dart';
import 'package:home_decor/features/auth/presentaion/screens/sign_in_screen.dart';
import 'package:home_decor/features/main/main_screen.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => sl<EmailAuthBloc>()),
        BlocProvider(create: (BuildContext context) => sl<SocialAuthBloc>()),
      ],
      child: SignUpScreen(),
    );
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  String? _statusMessage;
  bool _statusIsError = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    mobileController.dispose();
    dateController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed(BuildContext context) {
    if (_globalKey.currentState?.validate() ?? false) {
      setState(() => _statusMessage = null);
      context.read<EmailAuthBloc>().add(
        SignUpWithEmailEvent(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          name: nameController.text.trim(),
          date: dateController.text.trim(),
          mobilePhone: mobileController.text.trim(),
        ),
      );
    }
  }

  bool _isIgnoredSocialError(String message) {
    final msg = message.toLowerCase();
    return msg.contains('waiting for session') ||
        msg.contains('cancel') ||
        msg.contains('16');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AuthHeaderAppbar(title: 'Create Account'),
      backgroundColor: Color(0xFFFFFFFF),
      body: MultiBlocListener(
        listeners: [
          BlocListener<EmailAuthBloc, EmailAuthState>(
            listener: (BuildContext context, state) {
              if (state is EmailAuthError) {
                setState(() {
                  _statusMessage = state.message;
                  _statusIsError = true;
                });
              } else if (state is EmailAuthSuccess) {
                setState(() {
                  _statusMessage = 'Account created successfully';
                  _statusIsError = false;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => MainScreen(),
                  ),
                );
              }
            },
          ),
          BlocListener<SocialAuthBloc, SocialAuthState>(
            listener: (BuildContext context, state) {
              if (state is SocialAuthError) {
                if (_isIgnoredSocialError(state.message)) {
                  return;
                }
                setState(() {
                  _statusMessage = state.message;
                  _statusIsError = true;
                });
              } else if (state is SocialAuthSuccess) {
                setState(() {
                  _statusMessage = 'Account created successfully';
                  _statusIsError = false;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => MainScreen(),
                  ),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<EmailAuthBloc, EmailAuthState>(
          builder: (BuildContext context, state) {
            final socialState = context.watch<SocialAuthBloc>().state;
            final isLoading =
                state is EmailAuthLoading || socialState is SocialAuthLoading;

            return Stack(
              children: [
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 35),
                    child: Form(
                      key: _globalKey,
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            SizedBox(height: 30),
                            CustomTextFormField(
                              controller: nameController,
                              title: 'Full name',
                              hintText: 'Ahmed Elmansey',
                              validator: AppValidator.nameValidator,
                            ),
                            SizedBox(height: 15),
                            CustomTextFormField(
                              controller: emailController,
                              title: 'Email',
                              hintText: 'example@example.com',
                              validator: AppValidator.emailValidator,
                            ),
                            SizedBox(height: 15),
                            CustomTextFormField(
                              controller: mobileController,
                              title: 'Mobile Number',
                              hintText: '+ 123 456 789',
                              validator: AppValidator.phoneValidator,
                            ),
                            SizedBox(height: 15),
                            CustomTextFormField(
                              controller: dateController,
                              title: 'Date of birth',
                              hintText: 'DD / MM /YYY',
                              validator: AppValidator.dateOfBirthValidator,
                            ),
                            SizedBox(height: 15),
                            CustomTextFormField(
                              controller: passwordController,
                              title: 'Password',
                              hintText: '●●●●●●●●',
                              validator: AppValidator.passwordValidator,
                              obscureText: true,
                            ),
                            SizedBox(height: 15),
                            CustomTextFormField(
                              controller: confirmPasswordController,
                              title: 'Confirm Password',
                              hintText: '●●●●●●●●',
                              validator: (value) =>
                                  AppValidator.confirmPasswordValidator(
                                    value,
                                    passwordController.text,
                                  ),
                              obscureText: true,
                            ),
                            if (_statusMessage != null) ...[
                              SizedBox(height: 18),
                              InlineStateMessage(
                                message: _statusMessage!,
                                isError: _statusIsError,
                              ),
                            ],
                            SizedBox(height: 25),
                            Column(
                              children: [
                                Text(
                                  'By continuing, you agree to',
                                  style: TextStyle(
                                    color: Color(0xFF4B4544),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      color: Color(0xFF4B4544),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'Terms of Use',
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {},
                                      ),
                                      TextSpan(
                                        text: ' and ',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      TextSpan(
                                        text: 'Privacy Policy.',
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {},
                                      ),
                                    ],
                                  ),
                                ),
                                Center(
                                  child: Column(
                                    children: [
                                      SizedBox(height: 8),
                                      CustomElevatedButtonWidget(
                                        title: isLoading
                                            ? 'Creating...'
                                            : 'Sign Up',
                                        onPressed: isLoading
                                            ? () {}
                                            : () => _onSignUpPressed(context),
                                      ),
                                      SizedBox(height: 20),
                                      Text(
                                        'or sign up with',
                                        style: TextStyle(
                                          color: Color(0xFF363130),
                                          fontWeight: FontWeight.w300,
                                          fontSize: 13,
                                        ),
                                      ),
                                      SizedBox(height: 15),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SocialCircleButton(
                                            onTap: isLoading
                                                ? () {}
                                                : () {
                                                    setState(
                                                      () =>
                                                          _statusMessage = null,
                                                    );
                                                    context
                                                        .read<SocialAuthBloc>()
                                                        .add(
                                                          SignInWithFaceBookEvent(),
                                                        );
                                                  },
                                            path:
                                                'assets/images/facebook_icon.svg',
                                          ),
                                          SizedBox(width: 20),
                                          SocialCircleButton(
                                            onTap: isLoading
                                                ? () {}
                                                : () {
                                                    setState(
                                                      () =>
                                                          _statusMessage = null,
                                                    );
                                                    context
                                                        .read<SocialAuthBloc>()
                                                        .add(
                                                          SignInWithGoogleEvent(),
                                                        );
                                                  },
                                            path:
                                                'assets/images/gmail_icon.svg',
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 20),
                                      RichText(
                                        text: TextSpan(
                                          style: TextStyle(
                                            color: Color(0xFF363130),
                                            fontWeight: FontWeight.w300,
                                            fontSize: 13,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: 'Already have an account? ',
                                            ),
                                            TextSpan(
                                              text: 'Log in',
                                              style: TextStyle(
                                                color: Color(0xFFCC7861),
                                                fontWeight: FontWeight.w600,
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          SignInPage(),
                                                    ),
                                                  );
                                                },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 24),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (isLoading)
                  Container(
                    color: Colors.black.withValues(alpha: 0.12),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFCC7861),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
