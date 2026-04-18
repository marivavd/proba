import '../controllers/player_information_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 29-03-2026
/// Артем
/// экран для подробной информации об игроке
class PlayerInformationPage extends StatefulWidget {
  const PlayerInformationPage({super.key});

  @override
  State<PlayerInformationPage> createState() => _PlayerInformationPageState();
}

class _PlayerInformationPageState extends State<PlayerInformationPage>
    with LoggableWidgetState, CustomLogger {
  @override
  Widget build(BuildContext context) {
    return GetX<PlayerInformationPageController>(
      init: PlayerInformationPageController(),
      builder: (controller) {
        final player = controller.player.value;

        return Scaffold(
          body: Builder(
            builder: (context) {
              return SingleChildScrollView(
                child: Padding(
                  padding: .only(left: 30.w, right: 30.w, bottom: 4.h),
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
                                'Player\nInformation',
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
                            if (controller.errorMessage.value != null)
                              Padding(
                                padding: .only(bottom: 16.h),
                                child: Text(
                                  controller.errorMessage.value!,
                                  style: CustomStyles.poppinsRegular12.copyWith(
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            if (controller.isLoading.value && player == null)
                              Text(
                                'Loading...',
                                style: CustomStyles.poppinsRegular12.copyWith(
                                  color: context.palette.text,
                                ),
                              )
                            else if (player != null) ...[
                              Column(
                                crossAxisAlignment: .stretch,
                                children: [
                                  PlayerInfoCard(
                                    avatar: player.avatar,
                                    name: player.name,
                                    rank: player.rank,
                                    onlineStatus: player.status,
                                    earned: player.earned,
                                    staked: player.staked,
                                  ),
                                  Padding(
                                    padding: .only(top: 27.h, bottom: 20.h),
                                    child: Column(
                                      crossAxisAlignment: .stretch,
                                      spacing: 8.h,
                                      children: [
                                        Text(
                                          textAlign: .start,
                                          'DESCRIPTION',
                                          style: CustomStyles.poppinsBold6
                                              .copyWith(
                                                color: context.palette.pinkText,
                                              ),
                                        ),
                                        Row(
                                          spacing: 10.w,
                                          children: [
                                            for (
                                              var i = 0;
                                              i < player.categories.length &&
                                                  i < 4;
                                              i++
                                            ) ...[
                                              CustomTag(
                                                text: player.categories[i],
                                                onTap: (_) {},
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: .stretch,
                                children: [
                                  Padding(
                                    padding: .only(bottom: 12.h),
                                    child: Text(
                                      textAlign: .start,
                                      softWrap: true,
                                      'Player\nCombats',
                                      style: CustomStyles.poppinsBold14
                                          .copyWith(
                                            height: 22 / 14,
                                            color: context.palette.pinkText,
                                          ),
                                    ),
                                  ),
                                  Column(
                                    spacing: 10.h,
                                    children: [
                                      for (final game in controller.games) ...[
                                        GameCard(
                                          player1Avatar: game.hostAvatar,
                                          player2Avatar: game.guestAvatar,
                                          player1Name: game.hostName,
                                          player2Name: game.guestName,
                                          game: game.gameName,
                                          status: game.status,
                                          price: '\$${game.price}',
                                          additionalPlayers:
                                              game.additionalPlayers,
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ] else
                              Text(
                                'Player not selected',
                                style: CustomStyles.poppinsRegular12.copyWith(
                                  color: context.palette.text,
                                ),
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
      },
    );
  }
}
