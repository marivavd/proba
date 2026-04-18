import '../entities/game_entity.dart';
import '../entities/player_entity.dart';
import 'package:flutter/material.dart';

/// 29-03-2026
/// Артем
/// менеджер данных для хранения запасных тестовых данных и выбора игрока/игры
class DataManager {
  final List<PlayerEntity> _players = [
    .new(
      earnedThisWeek: 1000,
      id: '1',
      avatar: AssetImage('assets/images/checkerImg.png'),
      name: 'Scott Brown',
      rank: .gold,
      earned: 5000,
      staked: 2000,
      status: .online,
      categories: ['Action', 'Soccer'],
    ),
    .new(
      earnedThisWeek: 1000,
      id: '2',
      avatar: AssetImage('assets/images/checkerImg.png'),
      name: 'Scott Brown',
      rank: .gold,
      earned: 5000,
      staked: 2000,
      status: .online,
      categories: ['Action', 'Soccer'],
    ),
    .new(
      earnedThisWeek: 1000,
      id: '3',
      avatar: AssetImage('assets/images/checkerImg.png'),
      name: 'Scott Brown',
      rank: .gold,
      earned: 5000,
      staked: 2000,
      status: .online,
      categories: ['Action', 'Soccer'],
    ),
  ];

  List<GameEntity> get _games => [
    GameEntity(
      id: '1',
      host: _players[0],
      guests: _players,
      gameName: 'Image',
      status: .open,
      price: 4000,
      startDate: DateTime(2019, 11, 4),
      endDate: DateTime(2019, 11, 4),
      startTime: TimeOfDay(hour: 0, minute: 30),
      endTime: TimeOfDay(hour: 3, minute: 30),
      description:
          'Hi players, here’s the jerk; I need 6  solid gamers to join me on this quest playing NFS(Rivals 2) you all will be rewarded according to the ya’ positions, hits and points. Ready for this challange? Let’s rock!!!',
      category: 'Image',
      posPrizes: [2000, 1000, 500, 160],
    ),
    GameEntity(
      id: '2',
      host: _players[0],
      guests: _players,
      gameName: 'Circle',
      status: .cancelled,
      price: 7000,
      startDate: DateTime(2019, 11, 4),
      endDate: DateTime(2019, 11, 4),
      startTime: TimeOfDay(hour: 0, minute: 30),
      endTime: TimeOfDay(hour: 3, minute: 30),
      description:
          'Hi players, here’s the jerk; I need 6  solid gamers to join me on this quest playing NFS(Rivals 2) you all will be rewarded according to the ya’ positions, hits and points. Ready for this challange? Let’s rock!!!',
      category: 'Circle',
      posPrizes: [2000, 1000, 500, 160],
    ),
    GameEntity(
      id: '3',
      host: _players[0],
      guests: _players,
      gameName: 'NFS(Rivals 2)',
      status: .active,
      price: 4000,
      startDate: DateTime(2019, 11, 4),
      endDate: DateTime(2019, 11, 4),
      startTime: TimeOfDay(hour: 0, minute: 30),
      endTime: TimeOfDay(hour: 3, minute: 30),
      description:
          'Hi players, here’s the jerk; I need 6  solid gamers to join me on this quest playing NFS(Rivals 2) you all will be rewarded according to the ya’ positions, hits and points. Ready for this challange? Let’s rock!!!',
      category: 'Image',
      posPrizes: [2000, 1000, 500, 160],
    ),
    GameEntity(
      id: '4',
      host: _players[0],
      guests: _players,
      gameName: 'God Hand',
      status: .active,
      price: 4000,
      startDate: DateTime(2019, 11, 4),
      endDate: DateTime(2019, 11, 4),
      startTime: TimeOfDay(hour: 0, minute: 30),
      endTime: TimeOfDay(hour: 3, minute: 30),
      description:
          'Hi players, here’s the jerk; I need 6  solid gamers to join me on this quest playing NFS(Rivals 2) you all will be rewarded according to the ya’ positions, hits and points. Ready for this challange? Let’s rock!!!',
      category: 'Circle',
      posPrizes: [2000, 1000, 500, 160],
    ),
  ];

  final PlayerEntity _userPlayer = PlayerEntity(
    earnedThisWeek: 240.00,
    avatar: AssetImage('assets/images/checkerImg.png'),
    name: 'Stone Stellar',
    rank: .gold,
    earned: 2000,
    staked: 1000,
    status: .online,
    categories: ['image', 'circle'],
    id: '4',
  );

  PlayerEntity get userPlayer => _userPlayer;

  List<PlayerEntity> get players => _players;

  List<GameEntity> get games => _games;

  GameEntity? get chosenGame => _chosenGame;

  PlayerEntity? get chosenPlayer => _chosenPlayer;

  List<String> get _gameIds => games.map((game) => game.id).toList();

  List<String> get _playerIds => players.map((player) => player.id).toList();

  GameEntity? _chosenGame;
  PlayerEntity? _chosenPlayer;

  // метод для выбора игры, принимает id игры
  void chooseGame(String id) {
    _chosenGame = games[_gameIds.indexOf(id)];
  }

  // метод для выбора игрока, принимает id игрока
  void choosePlayerByID(String id) {
    _chosenPlayer = players[_playerIds.indexOf(id)];
  }

  // метод для выбора игрока, принимает Entity игрока
  void choosePlayer(PlayerEntity player) {
    _chosenPlayer = player;
  }
}
