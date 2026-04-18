import '../entities/auth_user_entity.dart';

/// 30-03-2026
/// Артем
/// domain репозиторий с запросами профиля
abstract interface class ProfileRepository {
  // запрос получения профиля, вовращает Entity пользователя
  Future<AuthUserEntity?> getProfile(
    // id пользователя
    String userId, {
    // запасной Entity пользователя
    AuthUserEntity? fallbackUser,
  });
}
