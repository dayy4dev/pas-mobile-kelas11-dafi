import 'package:dafi_23/controllers/login_controller.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../components/custom_textfield_login.dart';
import '../components/custom_button_login.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppTheme.accentSoft,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.restaurant_menu,
                        color: AppTheme.accent,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'PAS Kuliner',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.inkPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Masuk untuk memesan menu favorit Anda.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.inkSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          CustomTextFieldLogin(
                            controller: controller.txtUsername,
                            label: 'Username',
                            hintText: 'Masukkan username Anda',
                          ),
                          const SizedBox(height: 16),
                          CustomTextFieldLogin(
                            controller: controller.txtPassword,
                            label: 'Password',
                            hintText: 'Masukkan password Anda',
                            obscureText: true,
                          ),
                          const SizedBox(height: 24),
                          Obx(
                            () => controller.isLoading.value
                                ? const Center(child: CircularProgressIndicator())
                                : CustomButtonLogin(
                                    text: 'Masuk',
                                    onPressed: controller.login,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
