import 'package:logging_helper/logging_helper.dart';

import '../../../main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:get/get.dart';

/// 29-03-2026
/// Артем
/// экран для статистики пользователя
class StatisticPage extends StatefulWidget {
  const StatisticPage({super.key});

  @override
  State<StatisticPage> createState() => _StatisticPageState();
}

class _StatisticPageState extends State<StatisticPage>
    with LoggableWidgetState, CustomLogger {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(
        builder: (context) {
          return SingleChildScrollView(
            child: Padding(
              padding: .only(left: 30.w, right: 30.w),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Align(
                        alignment: .centerLeft,
                        child: Padding(
                          padding: .only(top: 60.h, bottom: 35.8.h),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Icon(
                              CustomIcons.arrowLeft,
                              color: context.palette.pinkText,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: .only(left: 10.w, right: 10.w, bottom: 16.h),
                        //TODO: хз почему такой большой визуальный отступ сверху
                        child: Text(
                          textAlign: .start,
                          softWrap: true,
                          'Statistics',
                          style: CustomStyles.poppinsBold22.copyWith(
                            height: 33 / 22,
                            color: context.palette.pinkText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .symmetric(horizontal: 10.w),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        SizedBox(
                          width: 295.w,
                          height: 100.h,
                          child: CustomCard(
                            child: Padding(
                              padding: .only(top: 13.h, left: 16.w),
                              child: Column(
                                spacing: 14.h,
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    'THIS WEEK EARNINGS',
                                    style: CustomStyles.poppinsRegular12
                                        .copyWith(color: context.palette.white),
                                  ),
                                  Text(
                                    '\$${statisticsUseCase.player.earnedThisWeek.toStringAsFixed(2)}',
                                    style: CustomStyles.poppinsBold30.copyWith(
                                      color: context.palette.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: .stretch,
                          spacing: 23.h,
                          children: [
                            Padding(
                              padding: .only(top: 26.h), //25.75
                              child: Column(
                                crossAxisAlignment: .stretch,
                                spacing: 8.h,
                                children: [
                                  Text(
                                    textAlign: .start,
                                    'Played Games',
                                    style: CustomStyles.poppinsBold12.copyWith(
                                      color: context.palette.pinkText,
                                      height: 18 / 12,
                                    ),
                                  ),
                                  Container(
                                    width: 250.w,
                                    height: 250 - 8.h,
                                    // -7.42 вообще надо делать через Stack
                                    color: Colors.grey,
                                    child: Text('Diagramma'),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: .stretch,
                              spacing: 8.h,
                              children: [
                                Text(
                                  textAlign: .start,
                                  'Scheduled Games',
                                  style: CustomStyles.poppinsBold12.copyWith(
                                    color: context.palette.pinkText,
                                    height: 18 / 12,
                                  ),
                                ),
                                Container(
                                  width: 250.w,
                                  height: 250,
                                  color: Colors.grey,
                                  child: Text('Scheduled Games'),
                                ),
                              ],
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
