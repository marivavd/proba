import '../../presentation/mappers/game_presentation_mapper.dart';
import 'data_manager.dart';
import '../../presentation/models/discover_models.dart';

/// 29-03-2026
/// Артем
/// юзкейс для получения списка игр для страницы DiscoverCombatsPage
class DiscoverCombatsUseCase {
  // менеджер данных с тестовыми данными
  final DataManager _dataManager;

  DiscoverCombatsUseCase({required DataManager dataManager})
    : _dataManager = dataManager;

  // метод для вызова юзкейса, возвращает список моделей игр
  // для страницы DiscoverCombatsPage
  List<DiscoverGameModel> call() =>
      _dataManager.games.map((game) => game.toDiscover()).toList();
}
