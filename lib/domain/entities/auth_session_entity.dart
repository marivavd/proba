import 'auth_user_entity.dart';

/// 29-03-2026
/// Артем
/// Entity для хранения данных об авторизации
class AuthSessionEntity {
  // токен доступа
  final String? accessToken;

  // токен обновления
  final String? refreshToken;

  // срок истечения в секундах
  final int? expiresIn;

  // тип токена
  final String? tokenType;

  // Entity с данными пользователя
  final AuthUserEntity user;

  const AuthSessionEntity({
    required this.user,
    this.accessToken,
    this.refreshToken,
    this.expiresIn,
    this.tokenType,
  });

  // метод для копирования с новым набором данных, переданных в метод,
  // возвращающий Entity с новыми данными
  AuthSessionEntity copyWith({
    String? accessToken,
    String? refreshToken,
    int? expiresIn,
    String? tokenType,
    AuthUserEntity? user,
  }) {
    return AuthSessionEntity(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      expiresIn: expiresIn ?? this.expiresIn,
      tokenType: tokenType ?? this.tokenType,
      user: user ?? this.user,
    );
  }
}
