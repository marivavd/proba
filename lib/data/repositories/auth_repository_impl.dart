import '../../domain/entities/entities.dart';
import '../../domain/exceptions/exceptions.dart';
import '../../domain/repositories/repositories.dart';
import '../data_sources/data_sources.dart';
import '../mappers/mappers.dart';
import 'package:logging_helper/logging_helper.dart';
import 'package:query/query.dart';

/// 30-03-2026
/// Артем
/// класс с реализацией репозитория с запросами авторизации
class AuthRepositoryImpl with CustomLogger implements AuthRepository {
  // источник API данных
  final ApiDataSource _apiDataSource;

  AuthRepositoryImpl({required ApiDataSource apiDataSource})
    : _apiDataSource = apiDataSource;

  @override
  Future<AuthSessionEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      final dto = await _apiDataSource.login(email: email, password: password);
      return dto.toAuthSessionEntity();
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
        message: 'Login failed',
        operation: 'login',
        cause: error,
      );
    }
  }

  @override
  Future<AuthSessionEntity> register({
    required String email,
    required String password,
    required String nickname,
  }) async {
    try {
      final dto = await _apiDataSource.register(
        email: email,
        password: password,
        nickname: nickname,
      );
      return dto.toAuthSessionEntity();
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
        message: 'Registration failed',
        operation: 'register',
        cause: error,
      );
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _apiDataSource.logout();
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
        message: 'Logout failed',
        operation: 'logout',
        cause: error,
      );
    }
  }
}
