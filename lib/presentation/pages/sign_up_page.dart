import 'package:appmetrica_plugin/appmetrica_plugin.dart';

import '../controllers/sign_up_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:logging_helper/logging_helper.dart';

import 'login_page.dart';

/// 30-03-2026
/// Артем
/// экран для регистрации
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage>
    with LoggableWidgetState, CustomLogger {
  @override
  Widget build(BuildContext context) {
    return GetX<SignUpPageController>(
      init: SignUpPageController(),
      builder: (controller) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: .only(top: 65.h, bottom: 45.h, left: 27.w, right: 27.w),
              child: Column(
                children: [
                  Container(
                    width: 321.w,
                    height: 247.h,
                    color: Colors.grey,
                    child: const Text('Image'),
                  ),
                  Padding(
                    padding: .only(
                      top: 26.h,
                      left: (52 - 27).w,
                      right: (60 - 27).w,
                    ),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Text(
                          textAlign: .left,
                          'Create Account',
                          style: CustomStyles.poppinsBold22.copyWith(
                            fontSize: 22.sp,
                            height: 33 / 22,
                            color: context.palette.pinkText,
                          ),
                        ),
                        Padding(
                          padding: .only(top: 12.h, bottom: 44.h),
                          child: Text(
                            textAlign: .left,
                            'Hi, kindly fill in the form to proceed combat',
                            style: CustomStyles.poppinsRegular12,
                          ),
                        ),
                        Column(
                          spacing: 24.h,
                          children: [
                            SizedBox(
                              width: 263.w,
                              child: GestureDetector(
                                onTap: () => AppMetrica.reportEvent(
                                  'Full Name input focused',
                                ),
                                child: CustomInput(
                                  controller: controller.fullNameController,
                                  hint: 'Full Name',
                                  type: .standard,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 263.w,
                              child: GestureDetector(
                                onTap: () => AppMetrica.reportEvent(
                                  'User Name input focused',
                                ),
                                child: CustomInput(
                                  controller: controller.userNameController,
                                  hint: 'User Name',
                                  type: .standard,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 263.w,
                              child: GestureDetector(
                                onTap: () => AppMetrica.reportEvent(
                                  'Phone input focused',
                                ),
                                child: CustomInput(
                                  controller: controller.phoneController,
                                  phonePrefixController:
                                      controller.phonePrefixController,
                                  hint: 'Your Phone',
                                  type: .phone,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 263.w,
                              child: GestureDetector(
                                onTap: () => AppMetrica.reportEvent(
                                  'Email input focused',
                                ),
                                child: CustomInput(
                                  controller: controller.emailController,
                                  hint: 'Email',
                                  type: .standard,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 263.w,
                              child: GestureDetector(
                                onTap: () => AppMetrica.reportEvent(
                                  'Password input focused',
                                ),
                                child: CustomInput(
                                  controller: controller.passwordController,
                                  hint: 'Password',
                                  type: .password,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 263.w,
                              child: GestureDetector(
                                onTap: () => AppMetrica.reportEvent(
                                  'Confirm Password input focused',
                                ),
                                child: CustomInput(
                                  controller:
                                      controller.confirmPasswordController,
                                  hint: 'Confirm Password',
                                  type: .password,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (controller.errorMessage.value != null)
                          Padding(
                            padding: .only(top: 16.h),
                            child: Text(
                              controller.errorMessage.value!,
                              style: CustomStyles.poppinsRegular12.copyWith(
                                color: Colors.red,
                              ),
                            ),
                          ),
                        Padding(
                          padding: .only(top: 44.h, bottom: 23.h),
                          child: CustomButton(
                            type: .filled,
                            onPressed: controller.isLoading.value
                                ? () {}
                                : () {
                                    logInfo(
                                      'User tapped registration form submit button',
                                    );
                                    AppMetrica.reportEvent(
                                      'User tapped registration form submit button',
                                    );
                                    controller.register();
                                  },
                            text: controller.isLoading.value
                                ? 'Creating...'
                                : 'Create Account',
                          ),
                        ),
                        Column(
                          children: [
                            Padding(
                              padding: .only(top: 7.h, bottom: 24.h),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: .only(bottom: 7.h),
                                    child: Text(
                                      'Connect With:',
                                      style: CustomStyles.poppinsRegular12
                                          .copyWith(height: 18 / 12),
                                    ),
                                  ),
                                  Row(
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
                                ],
                              ),
                            ),
                            Text(
                              'Already have an account?',
                              style: CustomStyles.poppinsRegular12.copyWith(
                                height: 18 / 12,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                logInfo('User tapped login navigation button');
                                AppMetrica.reportEvent(
                                  'User tapped login navigation button',
                                );
                                Get.off(() => const LoginPage());
                              },
                              child: Text(
                                'Login',
                                style: CustomStyles.poppinsBold12.copyWith(
                                  height: 18 / 12,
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
