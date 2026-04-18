import 'package:flutter/cupertino.dart';
import 'package:gametime_uikit/gametime_uikit.dart';

/// 28-03-2026
/// Артем
/// модель с данными пользователя для экрана LandingPage
class LandingUserModel {
  // аватар пользователя
  final DecorationImage avatar;
  // имя пользователя
  final String name;
  // ранг пользователя
  final PlayerRankType rank;

  const LandingUserModel({
    required this.avatar,
    required this.name,
    required this.rank,
  });
}
