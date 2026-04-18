import '../entities/game_summary_entity.dart';

/// 30-03-2026
/// Артем
/// domain репозиторий с запросами игр
abstract interface class GameRepository {
  // запрос получения всех игр, возвращает список Entity игр
  Future<List<GameSummaryEntity>> getAllGames();
}
