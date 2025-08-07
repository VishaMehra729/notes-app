import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notesapp/change_notifiers/registraction_controller.dart';
import 'package:notesapp/core/constants.dart';
import 'package:notesapp/core/validator.dart';
import 'package:notesapp/widgets/note_button.dart';
import 'package:notesapp/widgets/note_form_field.dart';
import 'package:notesapp/widgets/note_icon_button_outlined.dart';
import 'package:provider/provider.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  late final RegistractionController registractionController;
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  late final GlobalKey<FormState> formkey;
  @override
  void initState() {
    registractionController = context.read();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    formkey = GlobalKey();
    super.initState();
  }

  @override
  void dispose() {
    //registractionController.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Selector<RegistractionController, bool>(
              selector: (_, controller) => controller.isRegisterMode,
              builder: (_, isRegisterMode, __) => Form(
                key: formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      isRegisterMode ? 'Register' : 'Sign In',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 48,
                          fontFamily: 'Fredoka',
                          fontWeight: FontWeight.w600,
                          color: primary),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'In order to sync your notes to the cloud,you have to register /sign in to the app',
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 48),
                    if (isRegisterMode) ...[
                      NoteFormField(
                        controller: nameController,
                        labelText: 'Full name',
                        fillColor: white,
                        filled: true,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.next,
                        validator: Validator.nameValidator,
                        onChanged: (newValue) {
                          registractionController.fullName = newValue;
                        },
                      ),
                      SizedBox(height: 8),
                    ],
                    NoteFormField(
                      controller: emailController,
                      labelText: 'Email address',
                      fillColor: white,
                      filled: true,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: Validator.emailValidator,
                      onChanged: (newValue) {
                        registractionController.email = newValue;
                      },
                    ),
                    SizedBox(height: 8),
                    Selector<RegistractionController, bool>(
                      selector: (_, controller) => controller.isPasswordHidden,
                      builder: (_, isPasswordHidden, __) => NoteFormField(
                        controller: passwordController,
                        labelText: 'Password',
                        fillColor: white,
                        filled: true,
                        obscureText: isPasswordHidden,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            registractionController.isPasswordHidden =
                                !isPasswordHidden;
                          },
                          child: Icon(isPasswordHidden
                              ? FontAwesomeIcons.eye
                              : FontAwesomeIcons.eyeSlash),
                        ),
                        validator: Validator.passwordValidator,
                        onChanged: (newValue) {
                          registractionController.password = newValue;
                        },
                      ),
                    ),
                    SizedBox(height: 12),
                    if (!isRegisterMode) ...[
                      Text(
                        'Forgot Password',
                        style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 24,
                      )
                    ],
                    SizedBox(
                      height: 48,
                      child: Selector<RegistractionController, bool>(
                        selector: (_, controller) => controller.isLoading,
                        builder: (_, isLoading, __) => NoteButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (formkey.currentState?.validate() ??
                                      false) {
                                    registractionController
                                        .authenticateWithEmailAndPassword(
                                            context: context);
                                  }
                                },
                          child: isLoading
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: white,
                                  ),
                                )
                              : Text(isRegisterMode
                                  ? 'Create my account'
                                  : 'Log in '),
                        ),
                      ),
                    ),
                    SizedBox(height: 32),
                    Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(isRegisterMode
                              ? 'Or register with'
                              : 'Or sign with'),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                    SizedBox(height: 32),
                    Row(
                      children: [
                        Expanded(
                          child: NoteIconButtonOutlined(
                            icon: FontAwesomeIcons.google,
                            onPressed: () {},
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: NoteIconButtonOutlined(
                            icon: FontAwesomeIcons.facebook,
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 32),
                    Text.rich(
                      TextSpan(
                          text: isRegisterMode
                              ? 'Already have an account?'
                              : 'Don\'nt have an account?',
                          style: TextStyle(color: gray700),
                          children: [
                            TextSpan(
                                text: isRegisterMode ? 'Sign in' : 'Register',
                                style: TextStyle(
                                  color: primary,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    registractionController.isRegisterMode =
                                        !isRegisterMode;
                                  })
                          ]),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      )),
    );
  }
}
