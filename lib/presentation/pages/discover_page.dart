import '../controllers/discover_page_controller.dart';
import '../mappers/discover_player_presentation_mapper.dart';
import 'combat_information_page.dart';
import '../models/player_info_models.dart';
import 'player_information_page.dart';
import 'schedule_game_page.dart';
import 'statistic_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// экран для просмотра игр и игроков
class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage>
    with LoggableWidgetState, CustomLogger {
  final DiscoverPageController _controller = Get.put(DiscoverPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomBar(
        initIndex: 1,
        onSelected: (index) {
          switch (index) {
            case 0:
              Get.to(StatisticPage());
              break;
            case 1:
              break;
            case 2:
              Get.to(ScheduleGamePage());
              break;
            case 3:
              break;
            case 4:
              break;
          }
        },
      ),
      body: Obx(() {
        final games = _controller.games;
        final players = _controller.players;

        return Column(
          children: [
            Padding(
              padding: .only(bottom: 24.h),
              child: Container(
                decoration: BoxDecoration(
                  gradient: context.palette.mainGradient,
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: .centerLeft,
                      child: Padding(
                        padding: .only(top: 60.h, bottom: 35.8.h, left: 30.w),
                        child: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Icon(
                            CustomIcons.arrowLeft,
                            color: context.palette.white,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: .only(left: 30.w, right: 30.w),
                      child: Row(
                        crossAxisAlignment: .end,
                        mainAxisAlignment: .spaceBetween,
                        spacing: 2.w,
                        children: [
                          Text(
                            softWrap: true,
                            'Discover \nCombats',
                            style: CustomStyles.poppinsBold22.copyWith(
                              height: 33 / 22,
                              color: context.palette.white,
                            ),
                          ),
                          Text(
                            textAlign: .end,
                            softWrap: true,
                            'FILTER',
                            style: CustomStyles.poppinsBold12.copyWith(
                              height: 18 / 12,
                              color: context.palette.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: .only(top: 20.h, bottom: 29.h),
                      child: CustomInput(
                        controller: .new(),
                        type: .search,
                        hint: 'Search Combat',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: 6.h,
                    left: 30.w,
                    right: 30.w,
                  ),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: .only(bottom: 20.h),
                            child: CustomTitle(
                              title: 'Trending this week',
                              onTap: () => {},
                            ),
                          ),
                          Column(
                            spacing: 10.h,
                            children: [
                              for (
                                int i = 0;
                                i < games.length && i < 4;
                                i++
                              ) ...[
                                GestureDetector(
                                  onTap: () {
                                    _controller.chooseGame(games[i]);
                                    Get.to(CombatInformationPage());
                                  },
                                  child: GameCard(
                                    player1Avatar: games[i].hostAvatar,
                                    player2Avatar: games[i].guestAvatar,
                                    player1Name: games[i].hostName,
                                    player2Name: games[i].guestName,
                                    game: games[i].gameName,
                                    status: games[i].status,
                                    price: '\$${games[i].price}',
                                    additionalPlayers:
                                        games[i].additionalPlayers,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: .only(top: 41.h, bottom: 34.h),
                        child: Column(
                          children: [
                            Padding(
                              padding: .only(bottom: 20.h),
                              child: CustomTitle(
                                title: 'Most Popular Players',
                                onTap: () {},
                              ),
                            ),
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                for (
                                  int i = 0;
                                  i < players.length && i < 2;
                                  i++
                                ) ...[
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(
                                        const PlayerInformationPage(),
                                        arguments: PlayerInformationArgs(
                                          userId: players[i].id,
                                          fallbackPlayer: players[i]
                                              .toPlayerInfo(),
                                        ),
                                      );
                                    },
                                    child: PlayerCard(
                                      avatar: players[i].avatar,
                                      name: players[i].name,
                                      rank: players[i].rank,
                                      status: players[i].status,
                                      categories: players[i].categories,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: .only(bottom: 20.h),
                            child: CustomTitle(
                              title: 'Latest Combats',
                              onTap: () {},
                            ),
                          ),
                          Column(
                            spacing: 10.h,
                            children: [
                              for (
                                int i = 0;
                                i < games.length && i < 4;
                                i++
                              ) ...[
                                GestureDetector(
                                  onTap: () {
                                    _controller.chooseGame(games[i]);
                                    Get.to(CombatInformationPage());
                                  },
                                  child: GameCard(
                                    player1Avatar: games[i].hostAvatar,
                                    player2Avatar: games[i].guestAvatar,
                                    player1Name: games[i].hostName,
                                    player2Name: games[i].guestName,
                                    game: games[i].gameName,
                                    status: games[i].status,
                                    price: '\$${games[i].price}',
                                    additionalPlayers:
                                        games[i].additionalPlayers,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
