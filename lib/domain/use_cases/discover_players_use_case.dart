import '../../presentation/mappers/player_presentation_mapper.dart';
import 'data_manager.dart';
import '../../presentation/models/discover_models.dart';

/// 29-03-2026
/// Артем
/// юзкейс для получения списка игроков для страницы DiscoverCombatsPage
class DiscoverPlayersUseCase {
  // менеджер данных с тестовыми данными
  final DataManager _dataManager;

  DiscoverPlayersUseCase({required DataManager dataManager})
    : _dataManager = dataManager;

  // метод для вызова юзкейса, возвращает список моделей игроков
  // для страницы DiscoverCombatsPage
  List<DiscoverPlayerModel> call() =>
      _dataManager.players.map((player) => player.toDiscover()).toList();
}
