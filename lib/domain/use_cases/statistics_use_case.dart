import '../../presentation/mappers/player_presentation_mapper.dart';
import 'data_manager.dart';
import '../../presentation/models/statistics_models.dart';

/// 29-03-2026
/// Артем
/// юзкейс для получения статистики игрока
class StatisticsUseCase {
  // менеджер данных с тестовыми данными
  final DataManager _dataManager;

  StatisticsUseCase({required DataManager dataManager})
    : _dataManager = dataManager;

  PlayerStatisticsModel get player => _dataManager.userPlayer.toStatistics();
}
