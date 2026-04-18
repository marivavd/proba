import '../../domain/use_cases/login_use_case.dart';
import '../../domain/exceptions/exceptions.dart';
import 'current_user_profile_controller.dart';
import '../pages/landing_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// контроллер для корректного вызова юзкейсов на странице авторизации
class LoginPageController extends GetxController with CustomLogger {
  final LoginUseCase _loginUseCase = Get.find();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final errorMessage = RxnString();

  // метод для авторизации, автоматически берущий данные из контроллеров
  Future<void> login() async {
    FocusManager.instance.primaryFocus?.unfocus();
    errorMessage.value = _validate();
    if (errorMessage.value != null) {
      return;
    }

    try {
      isLoading.value = true;
      await _loginUseCase(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      await Get.find<CurrentUserProfileController>().loadProfile();
      Get.offAll(() => LandingPage());
    } on DomainException catch (error) {
      logError('Exception: $error');
      errorMessage.value = error.message;
    } catch (error) {
      logError('Exception: $error');
      errorMessage.value = 'Login failed';
    } finally {
      isLoading.value = false;
    }
  }

  String? _validate() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      return 'Fill in email and password';
    }
    if (!GetUtils.isEmail(email)) {
      return 'Enter a valid email';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
