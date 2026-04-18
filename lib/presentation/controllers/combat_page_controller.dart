import '../mappers/game_presentation_mapper.dart';
import '../../domain/use_cases/combat_info_use_case.dart';
import '../models/game_info_model.dart';
import 'package:get/get.dart';

/// 29-03-2026
/// Артем
/// контроллер вызывающий юзкейс получения подробных данных об игре
/// для экрана CombatInformationPage
class CombatPageController extends GetxController {
  final GetCombatInfoUseCase _getCombatInfoUseCase = Get.find();

  late final Rx<GameInfoModel> combatInfo;

  @override
  void onInit() {
    super.onInit();
    combatInfo = _getCombatInfoUseCase().toInfo().obs;
  }
}
