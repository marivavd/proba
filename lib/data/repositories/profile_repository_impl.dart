import '../../domain/entities/entities.dart';
import '../../domain/exceptions/exceptions.dart';
import '../../domain/repositories/repositories.dart';
import '../data_sources/data_sources.dart';
import '../mappers/mappers.dart';
import 'package:logging_helper/logging_helper.dart';
import 'package:query/query.dart';

/// 30-03-2026
/// Артем
/// класс с реализацией репозитория с запросами с профилями
class ProfileRepositoryImpl with CustomLogger implements ProfileRepository {
  // API источник данных
  final ApiDataSource _apiDataSource;

  ProfileRepositoryImpl({required ApiDataSource apiDataSource})
    : _apiDataSource = apiDataSource;

  @override
  Future<AuthUserEntity?> getProfile(
    String userId, {
    AuthUserEntity? fallbackUser,
  }) async {
    try {
      final profile = await _apiDataSource.getProfile(userId);
      if (profile == null) {
        return fallbackUser;
      }

      return profile.toAuthUserEntity(
        id: userId,
        email: fallbackUser?.email ?? '',
        fallbackNickname: fallbackUser?.nickname ?? userId,
      );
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
        message: 'Profile request failed',
        operation: 'getProfile',
        cause: error,
      );
    }
  }
}
