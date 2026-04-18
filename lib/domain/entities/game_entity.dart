import 'player_entity.dart';
import 'package:flutter/material.dart';
import 'package:gametime_uikit/gametime_uikit.dart';

/// 29-03-2026
/// Артем
/// Entity для хранения данных об игроке
class GameEntity {
  // Enitity хоста
  final PlayerEntity host;

  // список Entity гостей
  final List<PlayerEntity> guests;

  // название игры
  final String gameName;

  // статус игры
  final GameStatusType status;

  // призовой фонд
  final int price;

  // дата начала игры
  final DateTime startDate;

  // дата окончания игры
  final DateTime endDate;

  // время начала игры
  final TimeOfDay startTime;

  // время окончания игры
  final TimeOfDay endTime;

  // описание игры
  final String description;

  // категория
  final String category;

  // призы для разных мест
  final List<int> posPrizes;

  // id игры
  final String id;

  List<String> get playerIds => [
    host.id,
    for (var guest in guests) ...[guest.id],
  ];

  const GameEntity({
    required this.host,
    required this.guests,
    required this.gameName,
    required this.status,
    required this.price,
    required this.description,
    required this.category,
    required this.posPrizes,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.id,
  });
}
