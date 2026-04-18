import '../controllers/current_user_profile_controller.dart';
import '../mappers/auth_presentation_mapper.dart';
import '../models/player_info_models.dart';
import 'player_information_page.dart';
import 'schedule_game_page.dart';
import 'statistic_page.dart';
import '../../../domain/services/auth_session_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

import 'package:app/presentation/widgets/side_menu.dart';
import 'discover_page.dart';

/// 30-03-2026
/// Артем
/// домашний экран приложения для навигации по другим страницам
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with LoggableWidgetState, CustomLogger {
  @override
  Widget build(BuildContext context) {
    final profileController = Get.find<CurrentUserProfileController>();

    return Scaffold(
      drawer: SideMenu(),
      bottomNavigationBar: CustomBottomBar(
        onSelected: (index) {
          switch (index) {
            case 0:
              logInfo('User tapped bottom navigation Statistics button');
              Get.to(StatisticPage());
              break;
            case 1:
              logInfo('User tapped bottom navigation Discover button');
              Get.to(DiscoverPage());
              break;
            case 2:
              logInfo('User tapped bottom navigation Schedule button');
              Get.to(ScheduleGamePage());
              break;
            case 3:
              break;
            case 4:
              logInfo('User tapped bottom navigation Profile button');
              final authUser = Get.find<AuthSessionStore>().authSession?.user;
              if (authUser == null) {
                return;
              }

              Get.to(
                const PlayerInformationPage(),
                arguments: PlayerInformationArgs(
                  userId: authUser.id,
                  fallbackPlayer: authUser.toPlayerInfo(),
                ),
              );
              break;
          }
        },
      ),
      body: Builder(
        builder: (context) {
          return Padding(
            padding: .only(top: 57.h, left: 30.w, right: 27.w),
            child: Column(
              children: [
                Padding(
                  padding: .only(bottom: 35.h),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    crossAxisAlignment: .center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Scaffold.of(context).openDrawer();
                        },
                        child: Icon(
                          CustomIcons.text,
                          color: context.palette.pinkText,
                        ),
                      ),
                      Obx(() {
                        final currentUser = profileController.user.value;
                        if (currentUser == null) {
                          return Text(
                            profileController.isLoading.value
                                ? 'Loading...'
                                : 'Guest',
                            style: CustomStyles.poppinsRegular10.copyWith(
                              height: 15 / 10,
                              color: context.palette.text,
                            ),
                          );
                        }

                        return Row(
                          spacing: 2.w,
                          children: [
                            Container(
                              width: 24.r,
                              height: 24.r,
                              decoration: BoxDecoration(
                                gradient: context.palette.mainGradient,
                                shape: .circle,
                              ),
                              child: Padding(
                                padding: .all(1.r),
                                child: Container(
                                  width: 22.r,
                                  height: 22.r,
                                  decoration: BoxDecoration(
                                    shape: .circle,
                                    image: currentUser.avatar,
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              currentUser.name,
                              style: CustomStyles.poppinsRegular10.copyWith(
                                height: 15 / 10,
                                color: context.palette.text,
                              ),
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(right: 3.w, bottom: 6.h),
                      child: Column(
                        spacing: 10.h,
                        children: [
                          GestureDetector(
                            onTap: () {
                              logInfo('User tapped Schedule card');
                              Get.to(ScheduleGamePage());
                            },
                            child: SizedBox(
                              width: 315.w,
                              height: 169.h,
                              child: CustomCard(
                                child: Padding(
                                  padding: .only(
                                    top: 30.h,
                                    left: 24.w,
                                    bottom: 24.h /*23.67*/,
                                  ),
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment: .spaceBetween,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Column(
                                            crossAxisAlignment: .start,
                                            spacing: 10.h,
                                            children: [
                                              Text(
                                                textAlign: .left,
                                                'Schedule',
                                                style: CustomStyles
                                                    .poppinsBold12
                                                    .copyWith(
                                                      color:
                                                          context.palette.white,
                                                    ),
                                              ),
                                              SizedBox(
                                                width: 165.w,
                                                child: Text(
                                                  'Easily schedule event/games then find like minded players for battle. You up for it?',
                                                  style: CustomStyles
                                                      .poppinsRegular10
                                                      .copyWith(
                                                        color: context
                                                            .palette
                                                            .white,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Icon(
                                            CustomIcons.arrowRight,
                                            color: context.palette.white,
                                          ),
                                        ],
                                      ),
                                      Container(
                                        //TODO: надо делать через Stack чтобы был справа отступ от картинки
                                        width: 112.w,
                                        height: 107.h,
                                        color: Colors.grey,
                                        child: Center(child: Text('IMAGE')),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              logInfo('User tapped Statistics card');
                              Get.to(StatisticPage());
                            },
                            child: SizedBox(
                              width: 315.w,
                              height: 169.h,
                              child: CustomCard(
                                child: Padding(
                                  padding: .only(
                                    top: 30.h,
                                    left: 24.w,
                                    bottom: 24.h /*23.67*/,
                                  ),
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment: .spaceBetween,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Column(
                                            crossAxisAlignment: .start,
                                            spacing: 10.h,
                                            children: [
                                              Text(
                                                textAlign: .left,
                                                'Statistics',
                                                style: CustomStyles
                                                    .poppinsBold12
                                                    .copyWith(
                                                      color:
                                                          context.palette.white,
                                                    ),
                                              ),
                                              SizedBox(
                                                width: 165.w,
                                                child: Text(
                                                  'All data from previous and upcoming games can be found here',
                                                  style: CustomStyles
                                                      .poppinsRegular10
                                                      .copyWith(
                                                        color: context
                                                            .palette
                                                            .white,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Icon(
                                            CustomIcons.arrowRight,
                                            color: context.palette.white,
                                          ),
                                        ],
                                      ),
                                      Container(
                                        //TODO: надо делать через Stack чтобы был справа отступ от картинки
                                        width: 112.w,
                                        height: 107.h,
                                        color: Colors.grey,
                                        child: Center(child: Text('IMAGE')),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              logInfo('User tapped Discover card');
                              Get.to(DiscoverPage());
                            },
                            child: SizedBox(
                              width: 315.w,
                              height: 169.h,
                              child: CustomCard(
                                child: Padding(
                                  padding: .only(
                                    top: 30.h,
                                    left: 24.w,
                                    bottom: 24.h /*23.67*/,
                                  ),
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment: .spaceBetween,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Column(
                                            crossAxisAlignment: .start,
                                            spacing: 10.h,
                                            children: [
                                              Text(
                                                textAlign: .left,
                                                'Discover  Combats',
                                                style: CustomStyles
                                                    .poppinsBold12
                                                    .copyWith(
                                                      color:
                                                          context.palette.white,
                                                    ),
                                              ),
                                              SizedBox(
                                                width: 165.w,
                                                child: Text(
                                                  'Find out what’s new and compete among players with new challenges and earn cash with game points ',
                                                  style: CustomStyles
                                                      .poppinsRegular10
                                                      .copyWith(
                                                        color: context
                                                            .palette
                                                            .white,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Icon(
                                            CustomIcons.arrowRight,
                                            color: context.palette.white,
                                          ),
                                        ],
                                      ),
                                      Container(
                                        //TODO: надо делать через Stack чтобы был справа отступ от картинки
                                        width: 112.w,
                                        height: 107.h,
                                        color: Colors.grey,
                                        child: Center(child: Text('IMAGE')),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              // Get.to(MessagesPlayersPage()); /*Нету страницы*/
                            },
                            child: SizedBox(
                              width: 315.w,
                              height: 169.h,
                              child: CustomCard(
                                child: Padding(
                                  padding: .only(
                                    top: 30.h,
                                    left: 24.w,
                                    bottom: 24.h /*23.67*/,
                                  ),
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisAlignment: .spaceBetween,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Column(
                                            crossAxisAlignment: .start,
                                            spacing: 10.h,
                                            children: [
                                              Text(
                                                textAlign: .left,
                                                'Message Players',
                                                style: CustomStyles
                                                    .poppinsBold12
                                                    .copyWith(
                                                      color:
                                                          context.palette.white,
                                                    ),
                                              ),
                                              SizedBox(
                                                width: 165.w,
                                                child: Text(
                                                  'Found the profile of a player that interests you? Start a conversation',
                                                  style: CustomStyles
                                                      .poppinsRegular10
                                                      .copyWith(
                                                        color: context
                                                            .palette
                                                            .white,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Icon(
                                            CustomIcons.arrowRight,
                                            color: context.palette.white,
                                          ),
                                        ],
                                      ),
                                      Container(
                                        //TODO: надо делать через Stack чтобы был справа отступ от картинки
                                        width: 112.w,
                                        height: 107.h,
                                        color: Colors.grey,
                                        child: Center(child: Text('IMAGE')),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
