import '../../domain/entities/entities.dart';
import '../../domain/exceptions/exceptions.dart';
import '../../domain/repositories/repositories.dart';
import '../data_sources/data_sources.dart';
import '../mappers/mappers.dart';
import 'package:logging_helper/logging_helper.dart';
import 'package:query/query.dart';

/// 30-03-2026
/// Артем
/// класс с реализацией репозитория с запросами с играми
class GameRepositoryImpl with CustomLogger implements GameRepository {
  // API источник данных
  final ApiDataSource _apiDataSource;

  GameRepositoryImpl({required ApiDataSource apiDataSource})
    : _apiDataSource = apiDataSource;

  @override
  Future<List<GameSummaryEntity>> getAllGames() async {
    try {
      final games = await _apiDataSource.getAllGames();
      return games.map((game) => game.toGameSummaryEntity()).toList();
    } on DataException catch (error) {
      logError('Exception: $error');
      throw DomainException(
        message: error.message,
        operation: error.operation,
        cause: error.cause ?? error,
      );
    } catch (error) {
      logError('Exception: $error');
      throw DomainException(
        message: 'Get all games failed',
        operation: 'getAllGames',
        cause: error,
      );
    }
  }
}
