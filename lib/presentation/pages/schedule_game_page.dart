import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:logging_helper/logging_helper.dart';

/// 29-03-2026
/// Артем
/// экран для создания игры
class ScheduleGamePage extends StatefulWidget {
  const ScheduleGamePage({super.key});

  @override
  State<ScheduleGamePage> createState() => _ScheduleGamePageState();
}

class _ScheduleGamePageState extends State<ScheduleGamePage>
    with LoggableWidgetState, CustomLogger {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: .only(top: 60.h, left: 30.w, right: 27.w, bottom: 57.h),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: .only(bottom: 35.8.h),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  crossAxisAlignment: .center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(CustomIcons.arrowLeft, color: Colors.black),
                    ),
                  ],
                ),
              ),
              Text(
                textAlign: .left,
                'Schedule Game',
                style: CustomStyles.poppinsBold22.copyWith(height: 33 / 22),
              ),
              Padding(
                padding: .only(top: 30.h),
                child: CustomInput(
                  controller: .new(),
                  hint: 'Game Name',
                  type: .standard,
                ),
              ),
              Padding(
                padding: .only(top: 24.h),
                child: CustomSelector(
                  options: ['image', 'circle'],
                  label: 'Category',
                  onSelect: (String p1) {},
                ),
              ),
              Padding(
                padding: .only(top: 18.h, bottom: 47.h),
                child: CustomInput(
                  controller: .new(),
                  hint: 'Winning Price',
                  type: .standard,
                ),
              ),
              Column(
                spacing: 18.h,
                children: [
                  Row(
                    crossAxisAlignment: .end,
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Column(
                        spacing: 10.h,
                        children: [
                          CustomDateSelector(
                            label: 'FROM',
                            type: .day,
                            onChoose: (p1) {},
                          ),
                        ],
                      ),
                      CustomDateSelector(type: .time, onChoose: (p1) {}),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: .end,
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Column(
                        spacing: 10.h,
                        children: [
                          CustomDateSelector(
                            label: 'TO',
                            type: .day,
                            onChoose: (p1) {},
                          ),
                        ],
                      ),
                      CustomDateSelector(type: .time, onChoose: (p1) {}),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: .only(top: 106.h, bottom: 55.h),
                child: CustomInput(
                  controller: .new(),
                  hint: 'Description',
                  type: .standard,
                ),
              ),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'REMINDERS',
                    style: CustomStyles.poppinsRegular12.copyWith(
                      color: Colors.red,
                    ),
                  ),
                  Row(
                    spacing: 9.w,
                    children: [
                      CustomCheckbox(onChanged: (_) {}),
                      Text(
                        'Notification',
                        style: CustomStyles.poppinsRegular12.copyWith(),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: .only(top: 44.h),
                child: SizedBox(
                  width: 210.w,
                  child: CustomButton(
                    type: .filled,
                    text: 'Publish',
                    onPressed: () {
                      showDialog(
                        useSafeArea: false,
                        context: context,
                        builder: (context) {
                          return CustomDialog(
                            titleText: 'title',
                            buttonText: 'button',
                            onOk: () => Get.back(),
                            onCancel: () => Get.back(),
                          );
                        },
                      );
                    },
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
