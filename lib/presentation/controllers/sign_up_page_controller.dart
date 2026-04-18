import '../../domain/exceptions/exceptions.dart';
import '../../domain/use_cases/register_use_case.dart';
import 'current_user_profile_controller.dart';
import '../pages/landing_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// контроллер для корректного вызова юзкейсов на странице регистрации
class SignUpPageController extends GetxController with CustomLogger {
  final RegisterUseCase _registerUseCase = Get.find();

  final fullNameController = TextEditingController();
  final userNameController = TextEditingController();
  final phonePrefixController = TextEditingController(text: '+723');
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final errorMessage = RxnString();

  // метод для регистрации, автоматически берущий данные из контроллеров
  Future<void> register() async {
    FocusManager.instance.primaryFocus?.unfocus();
    errorMessage.value = _validate();
    if (errorMessage.value != null) {
      return;
    }

    try {
      isLoading.value = true;
      final session = await _registerUseCase(
        email: emailController.text.trim(),
        password: passwordController.text,
        nickname: _resolvedNickname,
      );

      if ((session.accessToken ?? '').isEmpty) {
        Get.snackbar(
          'Account created',
          'Registration completed. Confirm email and log in.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      await Get.find<CurrentUserProfileController>().loadProfile();
      Get.offAll(() => LandingPage());
    } on DomainException catch (error) {
      logError('Exception: $error');
      errorMessage.value = error.message;
    } catch (error) {
      logError('Exception: $error');
      errorMessage.value = 'Registration failed';
    } finally {
      isLoading.value = false;
    }
  }

  String get _resolvedNickname {
    final userName = userNameController.text.trim();
    final fullName = fullNameController.text.trim();
    return userName.isNotEmpty ? userName : fullName;
  }

  String? _validate() {
    final fullName = fullNameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (fullName.isEmpty || _resolvedNickname.isEmpty || email.isEmpty) {
      return 'Fill in all required fields';
    }
    if (!GetUtils.isEmail(email)) {
      return 'Enter a valid email';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }
    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    return null;
  }

  @override
  void onClose() {
    fullNameController.dispose();
    userNameController.dispose();
    phonePrefixController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
