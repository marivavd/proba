import '../../domain/entities/auth_user_entity.dart';
import '../models/landing_models.dart';
import '../models/player_info_models.dart';
import 'package:flutter/material.dart';
import 'package:gametime_uikit/gametime_uikit.dart';

/// 29-03-2026
/// Артем
/// экстеншн для преобразования моделей авторизации в presentation модели
extension AuthPresentationMapper on AuthUserEntity {
  // метод для преобразования в модель для экрана LandingPage,
  // возвращает преобразованную модель
  LandingUserModel toLanding() => LandingUserModel(
    avatar: DecorationImage(image: _resolveAvatar(), fit: BoxFit.cover),
    name: nickname,
    rank: PlayerRankType.gold,
  );

  // метод для преобразования в модель для экрана PlayerInformationPage,
  // возвращает преобразованную модель
  PlayerInfoModel toPlayerInfo() => PlayerInfoModel(
    avatar: DecorationImage(image: _resolveAvatar(), fit: BoxFit.cover),
    name: nickname,
    status: PlayerOnlineStatus.online,
    staked: 0,
    earned: 0,
    rank: PlayerRankType.gold,
    categories: const [],
    id: id,
  );

  ImageProvider<Object> _resolveAvatar() {
    final avatarUrl = this.avatarUrl;
    if (avatarUrl != null && avatarUrl.isNotEmpty) {
      return NetworkImage(avatarUrl);
    }

    return const AssetImage('assets/images/checkerImg.png');
  }
}
