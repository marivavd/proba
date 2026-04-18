import 'package:flutter/material.dart';
import 'package:gametime_uikit/gametime_uikit.dart';

/// 28-03-2026
/// Артем
/// Entity для хранения данных об игроке
class PlayerEntity {
  // аватар игрока
  final AssetImage avatar;
  // имя игрока
  final String name;
  // ранг игрока
  final PlayerRankType rank;
  // сколько заработано
  final int earned;
  // сколько поставлено
  final int staked;
  // статус онлайна игрока
  final PlayerOnlineStatus status;
  // список категорий игр
  final List<String> categories;
  // id игрока
  final String id;
  // кол-во заработанных денег за эту неделю
  final double earnedThisWeek;

  const PlayerEntity({
    required this.avatar,
    required this.name,
    required this.rank,
    required this.earned,
    required this.staked,
    required this.status,
    required this.categories,
    required this.id,
    required this.earnedThisWeek,
  });
}
