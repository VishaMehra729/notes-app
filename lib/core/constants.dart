import 'package:flutter/material.dart';

const Color primary = Color(0xffc39e18);

const Color gray900 = Color(0xff3e3e3e);
const Color gray700 = Color(0xff626262);
const Color gray500 = Color(0xff8e8e8e);
const Color gray300 = Color(0xffbebebe);
const Color gray100 = Color(0xffe9e9e9);
const Color background = Color(0xfff1f2f6);
const Color black = Colors.black;
const Color white = Colors.white;

const Map<String, String> authExceptionMapper = {
  'email-already-in-use':
      'This email is already taken. Try with a new email or sign in with the provided email!',
  'invalid-email': 'The provided email address is not valid!',
  'weak-password': 'Your password is too weak. Try with a strong password!',
  'user-disabled': 'Account with this email address is disabled!',
  'user-not-found': 'No account with this email address!',
  'wrong-password': 'The provided password is not correct!',
  'INVALID_LOGIN_CREDENTIALS': 'The provided email or password is not correct!',
  'too-many-requests': 'Too many requests. Try again later!',
  'network-request-failed':
      'Couldn\'t move forward. Check your internet connection!',
  'user-mismatch': 'Prvided credentials do not match!',
  'invalid-credential': 'Your provider\'s credentials are not valid!',
};
