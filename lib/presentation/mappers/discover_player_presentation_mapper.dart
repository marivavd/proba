import '../models/discover_models.dart';
import '../models/player_info_models.dart';

/// 29-03-2026
/// Артем
/// экстеншн для преобразования presentation моделей игрока
/// из экрана DiscoverCombatsPage в presentation модели
/// для экрана PlayerInformationPage
extension DiscoverPlayerPresentationMapper on DiscoverPlayerModel {
  // метод для преобразования в модель для экрана PlayerInformationPage,
  // возвращает преобразованную модель
  PlayerInfoModel toPlayerInfo() => PlayerInfoModel(
    avatar: avatar,
    name: name,
    status: status,
    staked: 0,
    earned: 0,
    rank: rank,
    categories: categories,
    id: id,
  );
}
