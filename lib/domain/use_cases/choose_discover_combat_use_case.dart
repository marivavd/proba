import 'data_manager.dart';
import '../../presentation/models/discover_models.dart';

/// 29-03-2026
/// Артем
/// юзкейс для обработки выбора игры на экране DiscoverCombats
class ChooseDiscoverCombatUseCase {
  // дата менеджер с тестовыми данными
  final DataManager _dataManager;

  ChooseDiscoverCombatUseCase({required DataManager dataManager})
    : _dataManager = dataManager;

  // функция для вызова юзкейса, принимает presentation модель игры
  void call(DiscoverGameModel game) {
    _dataManager.chooseGame(game.id);
  }
}
