import '../entities/auth_session_entity.dart';

/// 30-03-2026
/// Артем
/// domain репозиторий с запросами автроизации
abstract interface class AuthRepository {
  // запрос авторизации, возращающий Entity с данными об авторизации
  Future<AuthSessionEntity> login({
    // email пользователя
    required String email,
    // пароль пользователя
    required String password,
  });

  // запрос регистрации, возращающий Entity с данными об авторизации
  Future<AuthSessionEntity> register({
    // email пользователя
    required String email,
    // пароль пользователя
    required String password,
    // никнейм пользователя
    required String nickname,
  });

  // запрос выхода из аккаунта, ничего не возвращает
  Future<void> logout();
}
