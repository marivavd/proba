/// 30-03-2026
/// Артем
/// класс DTO модели для хранения данных об игре
class GameDto {
  // id игры
  final String id;

  // категория игры
  final String category;

  // на какое время записана
  final DateTime scheduledAt;

  // закончилась ли игра
  final bool isFinished;

  const GameDto({
    required this.id,
    required this.category,
    required this.scheduledAt,
    required this.isFinished,
  });
}
