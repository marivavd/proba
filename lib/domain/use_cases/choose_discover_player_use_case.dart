import 'data_manager.dart';
import '../../presentation/models/discover_models.dart';

/// 29-03-2026
/// Артем
/// юзкейс для обработки выбора игрока на экране DiscoverCombats
class ChooseDiscoverPlayerUseCase {
  // дата менеджер с тестовыми данными
  final DataManager _dataManager;

  ChooseDiscoverPlayerUseCase({required DataManager dataManager})
    : _dataManager = dataManager;

  // функция для вызова юзкейса, принимает presentation модель игрока
  void call(DiscoverPlayerModel player) {
    _dataManager.choosePlayerByID(player.id);
  }
}
