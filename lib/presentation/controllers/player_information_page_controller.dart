import '../../domain/exceptions/exceptions.dart';
import '../../domain/use_cases/player_info_use_case.dart';
import '../models/player_info_models.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// контроллер вызывающий юзкейс получения подробных данных об игроке
/// для экрана PlayerInformationPage
class PlayerInformationPageController extends GetxController with CustomLogger {
  final PlayerInfoUseCase _playerInfoUseCase = Get.find();

  final player = Rxn<PlayerInfoModel>();
  final games = <PlayerInfoGameModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadPlayerInformation();
  }

  // метод для загрузки информации об игроке
  Future<void> loadPlayerInformation() async {
    final args = Get.arguments as PlayerInformationArgs?;
    if (args == null) {
      errorMessage.value = 'Player not selected';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = null;
      final data = await _playerInfoUseCase(args);
      player.value = data.player;
      games.assignAll(data.games);
    } on DomainException catch (error) {
      logError('Exception: $error');
      errorMessage.value = error.message;
    } catch (error) {
      logError('Exception: $error');
      errorMessage.value = 'Failed to load player information';
    } finally {
      isLoading.value = false;
    }
  }
}
