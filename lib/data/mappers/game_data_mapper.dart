import '../../domain/entities/entities.dart';
import '../dto/dto.dart';

/// 30-03-2026
/// Артем
/// экстеншн для преобразования DTO модели игры в Entity игры
extension GameDtoDataMapper on GameDto {
  // метод преобразования DTO, возвращающий Entity
  GameSummaryEntity toGameSummaryEntity() {
    return GameSummaryEntity(
      id: id,
      category: category,
      scheduledAt: scheduledAt,
      isFinished: isFinished,
    );
  }
}
