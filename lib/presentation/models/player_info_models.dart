import 'package:flutter/material.dart';
import 'package:gametime_uikit/gametime_uikit.dart';

/// 29-03-2026
/// Артем
/// модель с данными игрока для экрана PlayerInformationPage
class PlayerInfoModel {
  // id игрока
  final String id;

  // аватар игрока
  final DecorationImage avatar;

  // имя игрока
  final String name;

  // статус онлайна игрока
  final PlayerOnlineStatus status;

  // код-во поставленных денег
  final int staked;

  // кол-во выигранных денег
  final int earned;

  // ранг игрока
  final PlayerRankType rank;

  // список категорий игр
  final List<String> categories;

  const PlayerInfoModel({
    required this.avatar,
    required this.name,
    required this.status,
    required this.staked,
    required this.earned,
    required this.rank,
    required this.categories,
    required this.id,
  });
}

/// модель с данными игры для экрана PlayerInfo
class PlayerInfoGameModel {
  // аватар хоста
  final DecorationImage hostAvatar;

  // аватар гостя
  final DecorationImage guestAvatar;

  // имя хоста
  final String hostName;

  // имя гостя
  final String guestName;

  // название игры
  final String gameName;

  // статус игры
  final GameStatusType status;

  // призовой фонд
  final int price;

  // кол-во дополнительных игроков
  final int? additionalPlayers;

  PlayerInfoGameModel({
    required this.hostAvatar,
    required this.guestAvatar,
    required this.hostName,
    required this.guestName,
    required this.gameName,
    required this.status,
    required this.price,
    this.additionalPlayers,
  });
}

/// модель с аргументами для получения подробных данных об игроке
class PlayerInformationArgs {
  // id пользователя
  final String userId;

  // запасная модель игрока
  final PlayerInfoModel fallbackPlayer;

  const PlayerInformationArgs({
    required this.userId,
    required this.fallbackPlayer,
  });
}

/// модель, содержащая все подробные данные об игроке для экрана PlayerInfo
class PlayerInformationData {
  // модель игрока
  final PlayerInfoModel player;
  // список моделей игр, где участвовал игрок
  final List<PlayerInfoGameModel> games;

  const PlayerInformationData({required this.player, required this.games});
}
