import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/customs/custom%20image.dart';
import 'package:swimmer_app/customs/customButtom.dart';
import 'package:swimmer_app/customs/customTextField.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscure = false;
  String? emailError;
  String? passwordError;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD7E0E6),
      body: Padding(
        padding: const EdgeInsets.only(top: 100),
        child: SingleChildScrollView(
          child: Column(
            children: [
              circleImage(height: 120, width: 120, opacity: 0.9, image: klogo),
              // SizedBox(height: 5),
              Text(
                "SWYFT",
                style: TextStyle(
                  color: Color(0XFF073B5C),
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 40,
                      right: 10,
                      left: 10,
                    ),
                    child: Column(
                      children: [
                        InputField(
                          controller: emailController,
                          // icon: Icons.email,
                          hint: "Email",
                          label: "Email",
                          keyboardType: TextInputType.emailAddress,
                          errorText: emailError,
                        ),
                        SizedBox(height: 20),
                        InputField(
                          controller: passwordController,
                          // icon: Icons.lock_outline,
                          hint: "password",
                          label: "Password",
                          obscure: obscure,
                          keyboardType: TextInputType.visiblePassword,
                          errorText: passwordError,
                          suffix: IconButton(
                            onPressed: () => setState(() => obscure = !obscure),
                            icon: Icon(
                              obscure
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 20,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: Custombuttom(
                            emailController: emailController,
                            passwordController: passwordController,
                            onError: (result) {
                              setState(() {
                                final msg = result.message ?? "Login failed";
                                emailError = msg;
                                passwordError = msg;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
