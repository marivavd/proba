import 'package:flutter/cupertino.dart';
import 'package:gametime_uikit/gametime_uikit.dart';

/// 28-03-2026
/// Артем
/// модель с подробными данными игры для экрана CombatInformationPage
class GameInfoModel {
  // список аватаров игроков
  final List<DecorationImage> avatars;

  // список имен игроков
  final List<String> names;

  // название игры
  final String gameName;

  // призовой фонд
  final int price;

  // статус игры
  final GameStatusType status;

  // описание игры
  final String description;

  // категория игры
  final String category;

  // список призов по местам
  final List<int> posPrizes;

  // дата начала
  final String startDate;

  // дата окончания
  final String endDate;

  // время начала
  final String startTime;

  // время окончания
  final String endTime;

  const GameInfoModel({
    required this.avatars,
    required this.names,
    required this.gameName,
    required this.price,
    required this.status,
    required this.description,
    required this.category,
    required this.posPrizes,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
  });
}
