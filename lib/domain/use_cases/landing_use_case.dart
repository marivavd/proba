import '../../presentation/mappers/player_presentation_mapper.dart';
import 'data_manager.dart';
import '../../presentation/models/landing_models.dart';

/// 29-03-2026
/// Артем
/// юзкейс для получения модели пользователя для страницы LandingPage
class LandingUseCase {
  // менеджер данных с тестовыми данными
  final DataManager _dataManager;

  LandingUseCase({required DataManager dataManager})
    : _dataManager = dataManager;

  LandingUserModel get userPlayer => _dataManager.userPlayer.toLanding();

  // метод для выбора пользователя
  void chooseUserPlayer() {
    _dataManager.choosePlayer(_dataManager.userPlayer);
  }
}
