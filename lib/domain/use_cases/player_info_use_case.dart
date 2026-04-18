import '../entities/entities.dart';
import '../repositories/repositories.dart';
import '../../presentation/models/player_info_models.dart';
import 'package:flutter/material.dart';
import 'package:gametime_uikit/gametime_uikit.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// юзкейс для вызова получения подробной информации об игроке
class PlayerInfoUseCase with CustomLogger {
  // репозиторий с запросами профиля
  final ProfileRepository _profileRepository;
  // репозиторий с запросами игр
  final GameRepository _gameRepository;

  PlayerInfoUseCase({
    required ProfileRepository profileRepository,
    required GameRepository gameRepository,
  }) : _profileRepository = profileRepository,
       _gameRepository = gameRepository;

  // функция для вызова юзкейса, возвращает подробные данные об игроке,
  // принимает модель аргументов получения инфорации об игроке
  Future<PlayerInformationData> call(PlayerInformationArgs args) async {
    logInfo('Starting player info request for user ${args.userId}');
    final profile = await _profileRepository.getProfile(
      args.userId,
      fallbackUser: AuthUserEntity(
        id: args.userId,
        email: '',
        nickname: args.fallbackPlayer.name,
      ),
    );
    final games = await _gameRepository.getAllGames();

    final player = PlayerInfoModel(
      avatar: args.fallbackPlayer.avatar,
      name: profile?.nickname ?? args.fallbackPlayer.name,
      status: args.fallbackPlayer.status,
      staked: args.fallbackPlayer.staked,
      earned: args.fallbackPlayer.earned,
      rank: args.fallbackPlayer.rank,
      categories: args.fallbackPlayer.categories,
      id: args.userId,
    );

    final result = PlayerInformationData(
      player: player,
      games: games.map((game) => _mapGame(game, player)).toList(),
    );

    logDebug('Player info request completed successfully for ${args.userId}');
    return result;
  }

  PlayerInfoGameModel _mapGame(GameSummaryEntity game, PlayerInfoModel player) {
    return PlayerInfoGameModel(
      hostAvatar: player.avatar,
      guestAvatar: DecorationImage(
        image: const AssetImage('assets/images/checkerImg.png'),
        fit: BoxFit.cover,
      ),
      hostName: player.name,
      guestName: game.isFinished ? 'Finished' : 'Scheduled',
      gameName: game.category,
      status: game.isFinished ? GameStatusType.closed : GameStatusType.open,
      price: 0,
      additionalPlayers: null,
    );
  }
}
