import '../../domain/entities/player_entity.dart';
import '../models/discover_models.dart';
import '../models/landing_models.dart';
import '../models/player_info_models.dart';
import '../models/statistics_models.dart';
import 'package:flutter/material.dart';

/// 29-03-2026
/// Артем
/// экстеншн для преобразования моделей игрока в presentation модели
extension PlayerPresentationMapper on PlayerEntity {
  // метод для преобразования в модель для экрана DiscoverCombatsPage,
  // возвращает преобразованную модель
  DiscoverPlayerModel toDiscover() => DiscoverPlayerModel(
    id: id,
    avatar: DecorationImage(image: avatar, fit: .contain),
    name: name,
    rank: rank,
    status: status,
    categories: categories,
  );

  // метод для преобразования в модель для экрана PlayerInformationPage,
  // возвращает преобразованную модель
  PlayerInfoModel toInfo() => PlayerInfoModel(
    id: id,
    avatar: DecorationImage(image: avatar, fit: .contain),
    name: name,
    status: status,
    staked: staked,
    earned: earned,
    rank: rank,
    categories: categories,
  );

  // метод для преобразования в модель для экрана LandingPage,
  // возвращает преобразованную модель
  LandingUserModel toLanding() => LandingUserModel(
    avatar: DecorationImage(image: avatar, fit: .contain),
    name: name,
    rank: rank,
  );

  // метод для преобразования в модель для экрана StatisticsPage,
  // возвращает преобразованную модель
  PlayerStatisticsModel toStatistics() =>
      PlayerStatisticsModel(earnedThisWeek: earnedThisWeek);
}
