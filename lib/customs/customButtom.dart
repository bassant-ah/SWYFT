import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/services/ApiClass.dart';
import 'package:swimmer_app/services/loginResult.dart';
import 'package:swimmer_app/services/saveToken.dart';
import 'package:swimmer_app/views/home_view.dart';
import 'package:swimmer_app/views/main_view.dart';

class Custombuttom extends StatelessWidget {
  const Custombuttom({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.onError,
  });
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final void Function(LoginResult result) onError;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        final data = await API().Login(
          email: emailController.text.trim(),
          password: passwordController.text,
        );
        if (!context.mounted) return;

        if (data.success) {
          final token = data.data!['token'];
          final role = data.data!['user']['role'];

          await TokenStorage.save(token: token, role: role);
          if (!context.mounted) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const MainView()),
          );
        } else {
          onError(data);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: const Text(
        'Login',
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      ),
    );
  }
}
