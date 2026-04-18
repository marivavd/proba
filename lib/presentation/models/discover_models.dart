import 'package:flutter/material.dart';
import 'package:gametime_uikit/gametime_uikit.dart';

/// 28-03-2026
/// Артем
/// модель с данными игры для экрана DiscoverCombats
class DiscoverGameModel {
  // id игры
  final String id;

  // аватар хоста
  final DecorationImage hostAvatar;

  // аватар гостя
  final DecorationImage guestAvatar;

  // имя хоста
  final String hostName;

  // имя гостя
  final String guestName;

  // имя игры
  final String gameName;

  // статус игры
  final GameStatusType status;

  // призовой фонд
  final int price;

  // кол-во остальных игроков
  final int? additionalPlayers;

  const DiscoverGameModel({
    required this.hostAvatar,
    required this.guestAvatar,
    required this.hostName,
    required this.guestName,
    required this.gameName,
    required this.status,
    required this.price,
    this.additionalPlayers,
    required this.id,
  });
}

/// модель с данными игрока для экрана DiscoverCombats
class DiscoverPlayerModel {
  // id игрока
  final String id;

  // аватар игрока
  final DecorationImage avatar;

  // имя игрока
  final String name;

  // ранг игрока
  final PlayerRankType rank;

  // статус онлайна игрока
  final PlayerOnlineStatus status;

  // список категорий
  final List<String> categories;

  DiscoverPlayerModel({
    required this.avatar,
    required this.rank,
    required this.status,
    required this.categories,
    required this.name,
    required this.id,
  });
}
