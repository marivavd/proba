import '../../domain/use_cases/choose_discover_combat_use_case.dart';
import '../../domain/use_cases/choose_discover_player_use_case.dart';
import '../../domain/use_cases/discover_combats_use_case.dart';
import '../../domain/use_cases/discover_players_use_case.dart';
import '../models/discover_models.dart';
import 'package:get/get.dart';

/// 29-03-2026
/// Артем
/// контроллер вызывающий юзкейсы получения данных об игроках и играх
/// и для выбора игроков и игр
/// для экрана DiscoverPage
class DiscoverPageController extends GetxController {
  final DiscoverCombatsUseCase _discoverCombatsUseCase = Get.find();
  final DiscoverPlayersUseCase _discoverPlayersUseCase = Get.find();
  final ChooseDiscoverCombatUseCase _chooseDiscoverCombatUseCase = Get.find();
  final ChooseDiscoverPlayerUseCase _chooseDiscoverPlayerUseCase = Get.find();

  late final RxList<DiscoverGameModel> games;
  late final RxList<DiscoverPlayerModel> players;

  @override
  void onInit() {
    super.onInit();
    games = _discoverCombatsUseCase().obs;
    players = _discoverPlayersUseCase().obs;
  }

  // метод выбора игры, принимает presentation модель игры
  void chooseGame(DiscoverGameModel game) {
    _chooseDiscoverCombatUseCase(game);
    games = _discoverCombatsUseCase().obs;
  }

  // метод выбора игрока, принимает presentation модель игрока
  void choosePlayer(DiscoverPlayerModel player) {
    _chooseDiscoverPlayerUseCase(player);
  }
}
