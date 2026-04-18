import '../controllers/login_page_controller.dart';
import 'sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// экран для авторизации
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with LoggableWidgetState, CustomLogger {
  @override
  Widget build(BuildContext context) {
    return GetX<LoginPageController>(
      init: LoginPageController(),
      builder: (controller) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: .only(top: 95.h, bottom: 45.h, right: 27.w),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Container(
                    width: 323.w,
                    height: 205.h,
                    color: Colors.grey,
                    child: const Text('Image'),
                  ),
                  Padding(
                    padding: .only(top: 41.h, left: 52.w, right: (60 - 27).w),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Text(
                          textAlign: .left,
                          'Welcome Back!',
                          style: CustomStyles.poppinsBold22.copyWith(
                            height: 33 / 22,
                          ),
                        ),
                        Padding(
                          padding: .only(top: 12.h, bottom: 40.h),
                          child: Text(
                            textAlign: .left,
                            'Hi, Kindly login to continue battle',
                            style: CustomStyles.poppinsRegular12,
                          ),
                        ),
                        Column(
                          spacing: 24.h,
                          children: [
                            SizedBox(
                              width: 263.w,
                              child: CustomInput(
                                controller: controller.emailController,
                                hint: 'Email',
                                type: .standard,
                              ),
                            ),
                            SizedBox(
                              width: 263.w,
                              child: CustomInput(
                                controller: controller.passwordController,
                                hint: 'Password',
                                type: .password,
                              ),
                            ),
                          ],
                        ),
                        if (controller.errorMessage.value != null)
                          Padding(
                            padding: .only(top: 12.h),
                            child: Text(
                              controller.errorMessage.value!,
                              style: CustomStyles.poppinsRegular12.copyWith(
                                color: Colors.red,
                              ),
                            ),
                          ),
                        Padding(
                          padding: .only(top: 8.h, bottom: 27.h),
                          child: Text(
                            textAlign: .right,
                            'Forgot Password?',
                            style: CustomStyles.poppinsRegular12,
                          ),
                        ),
                        Padding(
                          padding: .only(bottom: 23.h),
                          child: CustomButton(
                            type: .filled,
                            onPressed: controller.isLoading.value
                                ? () {}
                                : () {
                                    logInfo(
                                      'User tapped login form submit button',
                                    );
                                    controller.login();
                                  },
                            text: controller.isLoading.value
                                ? 'Logging in...'
                                : 'Let’s Combat!',
                          ),
                        ),
                        Column(
                          children: [
                            Padding(
                              padding: .only(bottom: 7.h),
                              child: Text(
                                'Connect With:',
                                style: CustomStyles.poppinsRegular12.copyWith(
                                  height: 18 / 12,
                                ),
                              ),
                            ),
                            Padding(
                              padding: .only(bottom: 18.h),
                              child: Row(
                                mainAxisAlignment: .center,
                                spacing: 15.w,
                                children: [
                                  Container(
                                    width: 35.r,
                                    height: 35.r,
                                    color: Colors.red,
                                  ),
                                  Container(
                                    width: 35.r,
                                    height: 35.r,
                                    color: Colors.blue,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Don’t have an account?',
                              style: CustomStyles.poppinsRegular12.copyWith(
                                height: 18 / 12,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                logInfo('User tapped create account button');
                                Get.off(() => const SignUpPage());
                              },
                              child: Text(
                                'Create Account',
                                style: CustomStyles.poppinsBold12.copyWith(
                                  height: 18 / 12,
                                  fontSize: 12.h,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
