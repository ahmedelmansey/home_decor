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
import 'package:home_decor/features/auth/presentaion/screens/forget_password_screen.dart';
import 'package:home_decor/features/auth/presentaion/screens/sign_up_screen.dart';
import 'package:home_decor/features/main/main_screen.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => sl<EmailAuthBloc>()),
        BlocProvider(create: (BuildContext context) => sl<SocialAuthBloc>()),
      ],
      child: SignInScreen(),
    );
  }
}

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  String? _statusMessage;
  bool _statusIsError = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed(BuildContext context) {
    if (_globalKey.currentState?.validate() ?? false) {
      setState(() => _statusMessage = null);
      context.read<EmailAuthBloc>().add(
        SignInWithEmailEvent(
          email: emailController.text.trim(),
          password: passwordController.text,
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
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AuthHeaderAppbar(title: 'Log In'),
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
                  _statusMessage = 'Logged in successfully';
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
                  _statusMessage = 'Logged in successfully';
                  _statusIsError = false;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MainScreen()),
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
                    child: SingleChildScrollView(
                      child: Form(
                        key: _globalKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 60),
                            Text(
                              'Welcome',
                              style: TextStyle(
                                color: Color(0xFF363130),
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Please enter your details to proceed.',
                              style: TextStyle(
                                color: Color(0xFF363130),
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 50),
                            CustomTextFormField(
                              controller: emailController,
                              title: 'Username or email',
                              hintText: 'example@example.com',
                              validator: AppValidator.emailValidator,
                            ),
                            SizedBox(height: 20),
                            CustomTextFormField(
                              controller: passwordController,
                              title: 'Password',
                              hintText: '●●●●●●●●',
                              validator: AppValidator.passwordValidator,
                              obscureText: true,
                            ),
                            if (_statusMessage != null) ...[
                              SizedBox(height: 18),
                              InlineStateMessage(
                                message: _statusMessage!,
                                isError: _statusIsError,
                              ),
                            ],
                            Center(
                              child: Column(
                                children: [
                                  SizedBox(height: 36),
                                  CustomElevatedButtonWidget(
                                    title: isLoading
                                        ? 'Logging In...'
                                        : 'Log In',
                                    onPressed: isLoading
                                        ? () {}
                                        : () => _onLoginPressed(context),
                                  ),
                                  SizedBox(height: 20),
                                  TextButton(
                                    onPressed: isLoading
                                        ? null
                                        : () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (BuildContext context) {
                                                  return ForgetPasswordPage();
                                                },
                                              ),
                                            );
                                          },
                                    child: Text(
                                      'Forgot Password?',
                                      style: TextStyle(
                                        color: Color(0xFF363130),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 120),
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SocialCircleButton(
                                        onTap: isLoading
                                            ? () {}
                                            : () {
                                                setState(
                                                  () => _statusMessage = null,
                                                );
                                                context
                                                    .read<SocialAuthBloc>()
                                                    .add(
                                                      SignInWithFaceBookEvent(),
                                                    );
                                              },
                                        path: 'assets/images/facebook_icon.svg',
                                      ),
                                      SizedBox(width: 20),
                                      SocialCircleButton(
                                        onTap: isLoading
                                            ? () {}
                                            : () {
                                                setState(
                                                  () => _statusMessage = null,
                                                );
                                                context
                                                    .read<SocialAuthBloc>()
                                                    .add(
                                                      SignInWithGoogleEvent(),
                                                    );
                                              },
                                        path: 'assets/images/gmail_icon.svg',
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
                                          text: "Don’t have an account? ",
                                        ),
                                        TextSpan(
                                          text: 'Sign Up',
                                          style: TextStyle(
                                            color: Color(0xFFCC7861),
                                            fontWeight: FontWeight.w600,
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) => SignUpPage(),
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
