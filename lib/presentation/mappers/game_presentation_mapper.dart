import 'package:intl/intl.dart';

import '../../domain/entities/game_entity.dart';
import '../models/discover_models.dart';
import '../models/game_info_model.dart';
import '../models/player_info_models.dart';
import 'package:flutter/material.dart';

/// 29-03-2026
/// Артем
/// экстеншн для преобразования моделей игр в presentation модели
extension GamePresentationMapper on GameEntity {
  // метод для преобразования в модель для экрана DiscoverCombatsPage,
  // возвращает преобразованную модель
  DiscoverGameModel toDiscover() => DiscoverGameModel(
    id: id,
    hostAvatar: DecorationImage(image: host.avatar, fit: .contain),
    guestAvatar: DecorationImage(image: guests[0].avatar, fit: .contain),
    hostName: host.name,
    guestName: guests[0].name,
    gameName: gameName,
    status: status,
    price: price,
    additionalPlayers: guests.length > 1 ? guests.length - 1 : null,
  );

  // метод для преобразования в модель для экрана CombatInformationPage,
  // возвращает преобразованную модель
  GameInfoModel toInfo() => GameInfoModel(
    avatars: [
      DecorationImage(image: host.avatar, fit: .contain),
      for (var guest in guests) ...[
        DecorationImage(image: guest.avatar, fit: .contain),
      ],
    ],
    names: [
      host.name,
      for (var guest in guests) ...[guest.name],
    ],
    gameName: gameName,
    price: price,
    status: status,
    description: description,
    category: category,
    posPrizes: posPrizes,
    startDate: _dateConverter(startDate),
    endDate: _dateConverter(endDate),
    startTime: _timeConverter(startTime),
    endTime: _timeConverter(endTime),
  );

  // метод для преобразования в модель для экрана PlayerInformationPage,
  // возвращает преобразованную модель
  PlayerInfoGameModel toPlayerInfo() => PlayerInfoGameModel(
    hostAvatar: DecorationImage(image: host.avatar, fit: .contain),
    guestAvatar: DecorationImage(image: guests[0].avatar, fit: .contain),
    hostName: host.name,
    guestName: guests[0].name,
    gameName: gameName,
    status: status,
    price: price,
    additionalPlayers: guests.length > 1 ? guests.length - 1 : null,
  );
}

String _dateConverter(DateTime date) =>
    DateFormat('EEE, MMM d,yyyy').format(date).toUpperCase();

String _timeConverter(TimeOfDay time) => DateFormat(
  'hh:mm a',
).format(DateTime(0, 0, 0, time.hour, time.minute)).toUpperCase();
