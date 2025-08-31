import 'package:firebase_auth_project/injection.dart';
import 'package:firebase_auth_project/presentation/core/router/app_router.dart';
import 'package:firebase_auth_project/presentation/login/widget/forgot_password_widget.dart';
import 'package:firebase_auth_project/presentation/login/widget/text_field.dart';
import 'package:flutter/material.dart';

class InputScreen extends StatelessWidget {
  final bool isSignIn;
  const InputScreen({super.key, required this.isSignIn});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            isSignIn ? 'SignIn' : "SignUP",
            style: TextStyle(
              fontSize: 24,
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),
        if (!isSignIn) BuildTextField(label: 'Name', icon: Icons.person),
        const SizedBox(height: 20),
        BuildTextField(label: 'Email', icon: Icons.mail),
        const SizedBox(height: 20),
        BuildTextField(label: 'Password', icon: Icons.remove_red_eye),
        TextButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) => ForgotPasswordWidget(),
            );
          },
          child: Text(isSignIn ? 'forgot password?' : ''),
        ),
        SizedBox(
          width: 300,
          child: ElevatedButton(
            onPressed: () {
              getIt<AppRouter>().replace(const HomeRoute());
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
            child: Text(isSignIn ? 'SignIn' : "SignUP"),
          ),
        ),
      ],
    );
  }
}
