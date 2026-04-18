import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:logging_helper/logging_helper.dart';

import '../controllers/combat_page_controller.dart';
import 'game_circle_page.dart';
import 'game_image_page.dart';

/// 29-03-2026
/// Артем
/// экран для подробной информации об игре
class CombatInformationPage extends StatefulWidget {
  const CombatInformationPage({super.key});

  @override
  State<CombatInformationPage> createState() => _CombatInformationPageState();
}

Map<int, String> get _stConverter => {1: 'ST', 2: 'ND', 3: 'RD'};

class _CombatInformationPageState extends State<CombatInformationPage>
    with LoggableWidgetState, CustomLogger {
  final CombatPageController _controller = Get.put(CombatPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final combatInfo = _controller.combatInfo.value;

        return SingleChildScrollView(
          child: Padding(
            padding: .only(left: 30.w, right: 30.w, bottom: 44.h),
            child: Column(
              children: [
                Padding(
                  padding: .only(bottom: 16.h),
                  child: Column(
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
                        padding: .symmetric(horizontal: 10.w),
                        child: Text(
                          textAlign: .start,
                          softWrap: true,
                          'Combat\nInformation',
                          style: CustomStyles.poppinsBold22.copyWith(
                            height: 33 / 22,
                            color: context.palette.pinkText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: .symmetric(horizontal: 10.w),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      GameInfoCard(
                        gameName: combatInfo.gameName,
                        status: combatInfo.status,
                        price: combatInfo.price,
                        avatars: combatInfo.avatars,
                        playerNames: combatInfo.names,
                      ),
                      Column(
                        crossAxisAlignment: .stretch,
                        spacing: 23.h,
                        children: [
                          Padding(
                            padding: .only(top: 27.h),
                            child: Column(
                              crossAxisAlignment: .stretch,
                              spacing: 8.h,
                              children: [
                                Text(
                                  textAlign: .start,
                                  'DESCRIPTION',
                                  style: CustomStyles.poppinsBold6.copyWith(
                                    color: context.palette.pinkText,
                                  ),
                                ),
                                Text(
                                  combatInfo.description,
                                  style: CustomStyles.poppinsRegular10.copyWith(
                                    color: context.palette.text,
                                  ),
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
                                'CATEGORY',
                                style: CustomStyles.poppinsBold6.copyWith(
                                  color: context.palette.pinkText,
                                ),
                              ),
                              Text(
                                combatInfo.category,
                                style: CustomStyles.poppinsRegular10.copyWith(
                                  color: context.palette.text,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Row(
                                spacing: 30.w,
                                //TODO: на макете 34, но тогда справа паддинг 20, а это костылить надо с падингими
                                children: [
                                  for (
                                    int i = 0;
                                    i < combatInfo.posPrizes.length && i < 3;
                                    i++
                                  ) ...[
                                    CustomInfo(
                                      title:
                                          '${i + 1}${_stConverter[i + 1]} Position',
                                      description:
                                          '\$${combatInfo.posPrizes[i]}',
                                    ),
                                  ],
                                  if (combatInfo.posPrizes.length > 3)
                                    CustomInfo(
                                      title: '4TH 5TH 6TH POSITION',
                                      description:
                                          '\$${combatInfo.posPrizes[3]}',
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: .symmetric(vertical: 30.h),
                        child: SizedBox(
                          width: 251.w,
                          height: 152.h,
                          child: CustomCard(
                            child: Padding(
                              padding: .only(top: 17.h, left: 20.w),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Row(
                                    spacing: 4.w,
                                    crossAxisAlignment: .center,
                                    children: [
                                      Icon(
                                        CustomIcons.clock,
                                        size: 10.r,
                                        color: context.palette.white,
                                      ),
                                      Text(
                                        'TIME INTERVAL',
                                        style: CustomStyles.poppinsBold10
                                            .copyWith(
                                              color: context.palette.white,
                                            ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 14.h),
                                  Row(
                                    spacing: 73.w,
                                    children: [
                                      Column(
                                        spacing: 8.h,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Text(
                                            'FROM',
                                            style: CustomStyles.poppinsBold6
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                          Text(
                                            combatInfo.startDate,
                                            style: CustomStyles.poppinsRegular10
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        spacing: 8.h,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Text(
                                            'FROM',
                                            style: CustomStyles.poppinsBold6
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                          Text(
                                            combatInfo.startTime,
                                            style: CustomStyles.poppinsRegular10
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 23.h),
                                  Row(
                                    spacing: 73.w,
                                    children: [
                                      Column(
                                        spacing: 8.h,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Text(
                                            'TO',
                                            style: CustomStyles.poppinsBold6
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                          Text(
                                            combatInfo.endDate,
                                            style: CustomStyles.poppinsRegular10
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        spacing: 8.h,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Text(
                                            'TO',
                                            style: CustomStyles.poppinsBold6
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                          Text(
                                            combatInfo.endTime,
                                            style: CustomStyles.poppinsRegular10
                                                .copyWith(
                                                  color: context.palette.white,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        textAlign: .left,
                        'REMINDERS',
                        style: CustomStyles.poppinsBold6.copyWith(
                          height: 9 / 6,
                          color: context.palette.pinkText,
                        ),
                      ),
                      Padding(
                        padding: .only(top: 7.h, bottom: 45.h),
                        child: Row(
                          spacing: 9.w,
                          children: [
                            CustomCheckbox(onChanged: (_) {}),
                            Text(
                              'Notification',
                              style: CustomStyles.poppinsRegular12.copyWith(),
                            ),
                          ],
                        ),
                      ),
                      CustomButton(
                        type: .filled,
                        text: 'Join Combat!',
                        onPressed: () {
                          showDialog(
                            useSafeArea: false,
                            context: context,
                            builder: (context) => CustomDialog(
                              titleText: 'Successfully Join Combat',
                              buttonText: 'Discover combats',
                              descriptionText:
                                  'Wanna know more information bout’ this competition?',
                              onOk: () {
                                Get.close(2);
                              },
                              onCancel: () {
                                if (combatInfo.category == 'Image') {
                                  Get.off(GameImagePage());
                                } else if (combatInfo.category == 'Circle') {
                                  Get.off(GameCirclePage());
                                }
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
