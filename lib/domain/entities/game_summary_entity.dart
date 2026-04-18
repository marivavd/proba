/// 30-03-2026
/// Артем
/// Entity для хранения данных об игре
class GameSummaryEntity {
  // id игры
  final String id;

  // категория игры
  final String category;

  // на какое время записанна игры
  final DateTime scheduledAt;

  // завершилась ли игра
  final bool isFinished;

  const GameSummaryEntity({
    required this.id,
    required this.category,
    required this.scheduledAt,
    required this.isFinished,
  });
}
