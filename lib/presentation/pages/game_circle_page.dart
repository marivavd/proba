import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 29-03-2026
/// Артем
/// экран для игры Circle
class GameCirclePage extends StatefulWidget {
  const GameCirclePage({super.key});

  @override
  State<GameCirclePage> createState() => _GameCirclePageState();
}

class _GameCirclePageState extends State<GameCirclePage>
    with LoggableWidgetState, CustomLogger {
  final _isRunning = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(
        builder: (context) {
          return SingleChildScrollView(
            child: Padding(
              padding: .only(left: 30.w, right: 30.w, top: 55.h),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Text(
                        textAlign: .center,
                        'Game Circle',
                        style: CustomStyles.poppinsBold22.copyWith(
                          height: 33 / 22,
                          color: context.palette.pinkText,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .only(top: 10.h, left: 10.h, right: 10.w),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        CustomTimer(isRunning: _isRunning),
                        Column(
                          crossAxisAlignment: .stretch,
                          children: [
                            Padding(
                              padding: .only(top: 130.h, bottom: 187.h),
                              //top:25.18
                              child: Container(
                                width: 150.w,
                                height: 150.h,
                                color: Colors.grey,
                                child: Text('Puzzle'),
                              ),
                            ),
                            CustomButton(
                              type: .filled,
                              text: 'Surrender',
                              onPressed: () {
                                showDialog(
                                  useSafeArea: false,
                                  context: context,
                                  builder: (context) => CustomDialog(
                                    titleText: 'You Lost',
                                    buttonText: 'Discover combats',
                                    onOk: () => Get.close(3),
                                    onCancel: () => Get.close(3),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
