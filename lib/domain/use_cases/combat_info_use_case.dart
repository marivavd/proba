import '../entities/game_entity.dart';
import 'data_manager.dart';

/// 29-03-2026
/// Артем
/// юзкейс для получения выбранной игры из менеджера данных
class GetCombatInfoUseCase {
  // менеджер данных с тестовыми данными
  final DataManager _dataManager;

  const GetCombatInfoUseCase({required DataManager dataManager})
    : _dataManager = dataManager;

  // функция для вызова юзкейса, возвращает Entity игры
  GameEntity call() => _dataManager.chosenGame!;
}
