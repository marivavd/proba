import '../../domain/services/services.dart';
import '../controllers/controllers.dart';
import '../mappers/mappers.dart';
import '../models/models.dart';
import '../pages/pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// боковое меню для экрана LandingPage
class SideMenu extends StatelessWidget with CustomLogger {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.find<CurrentUserProfileController>();

    return Drawer(
      shape: RoundedRectangleBorder(borderRadius: .circular(0.r)),
      width: .infinity,
      child: Scaffold(
        body: Column(
          children: [
            Row(
              mainAxisAlignment: .end,
              children: [
                Padding(
                  padding: .only(right: 44.w, top: 68.h),
                  child: GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(
                      CustomIcons.close,
                      color: context.palette.pinkText,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: .only(left: 60.w, top: 21.h, bottom: 53.h, right: 60.w),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Obx(() {
                    final currentUser = profileController.user.value;

                    return Row(
                      spacing: 11.w,
                      children: [
                        Container(
                          width: 56.r,
                          height: 56.r,
                          decoration: BoxDecoration(
                            gradient: context.palette.mainGradient,
                            shape: .circle,
                          ),
                          child: Padding(
                            padding: .all(2.r),
                            child: Container(
                              width: 52.r,
                              height: 52.r,
                              decoration: BoxDecoration(
                                shape: .circle,
                                image: currentUser?.avatar,
                              ),
                            ),
                          ),
                        ),
                        Column(
                          spacing: 2.h,
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              currentUser?.name ??
                                  (profileController.isLoading.value
                                      ? 'Loading...'
                                      : 'Guest'),
                              style: CustomStyles.poppinsBold16.copyWith(
                                height: 24 / 16,
                                color: context.palette.pinkText,
                              ),
                            ),
                            if (currentUser != null)
                              PlayerRank(rank: currentUser.rank, size: .small),
                          ],
                        ),
                      ],
                    );
                  }),
                  Padding(
                    padding: .only(top: 53.h, bottom: 101.25.h),
                    child: Column(
                      crossAxisAlignment: .start,
                      spacing: 34.4.h,
                      children: [
                        CustomButton(
                          type: .tertiary,
                          text: 'My Profile',
                          icon: Icon(
                            CustomIcons.profile,
                            size: 16.r,
                            color: context.palette.pinkText,
                          ),
                          onPressed: () {
                            logInfo('User tapped side menu My Profile button');
                            final authUser =
                                Get.find<AuthSessionStore>().authSession?.user;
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
                          },
                        ),
                        CustomButton(
                          type: .tertiary,
                          text: 'Schedule',
                          icon: Icon(
                            CustomIcons.scheduleSmall,
                            size: 16.r,
                            color: context.palette.pinkText,
                          ),
                          onPressed: () {
                            logInfo('User tapped side menu Schedule button');
                            Get.to(ScheduleGamePage());
                          },
                        ),
                        CustomButton(
                          type: .tertiary,
                          text: 'Statistics',
                          icon: Icon(
                            CustomIcons.settings,
                            size: 16.r,
                            color: context.palette.pinkText,
                          ),
                          onPressed: () {
                            logInfo('User tapped side menu Statistics button');
                            Get.to(StatisticPage());
                          },
                        ),
                        CustomButton(
                          type: .tertiary,
                          text: 'Discover Combat',
                          icon: Icon(
                            CustomIcons.location,
                            size: 16.r,
                            color: context.palette.pinkText,
                          ),
                          onPressed: () {
                            logInfo(
                              'User tapped side menu Discover Combat button',
                            );
                            Get.to(DiscoverPage());
                          },
                        ),
                        CustomButton(
                          type: .tertiary,
                          text: 'Chat',
                          icon: Icon(
                            CustomIcons.comment,
                            size: 16.r,
                            color: context.palette.pinkText,
                          ),
                          onPressed: () {},
                        ),
                        CustomButton(
                          type: .tertiary,
                          text: 'Change Language',
                          icon: Icon(
                            CustomIcons.language,
                            size: 16.r,
                            color: context.palette.pinkText,
                          ),
                          onPressed: () {},
                        ),
                        CustomButton(
                          type: .tertiary,
                          text: 'Change App Skin',
                          icon: Icon(
                            CustomIcons.brightness,
                            size: 16.r,
                            color: context.palette.pinkText,
                          ),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      CustomButton(
                        type: .tertiary,
                        onPressed: () {
                          logInfo('User tapped side menu Logout button');
                        },
                        text: 'Logout',
                        icon: Icon(
                          CustomIcons.logoutIcon,
                          color: context.palette.pinkText,
                          size: 18.r,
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
    );
  }
}
