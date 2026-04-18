import 'profile_dto.dart';

/// 30-03-2026
/// Артем
/// класс DTO модели для хранения данных об авторизации
class AuthDto {
  // токен доступа
  final String? accessToken;

  // токен обновления
  final String? refreshToken;

  // срок истечения в секундах
  final int? expiresIn;

  // тип токена
  final String? tokenType;

  // DTO модель с данными пользователя
  final UserDto user;

  const AuthDto({
    this.accessToken,
    this.refreshToken,
    this.expiresIn,
    this.tokenType,
    required this.user,
  });
}

/// класс DTO модели для хранения данных о пользователе
class UserDto {
  // Id пользователя
  final String id;

  // email пользователя
  final String email;

  // DTO модель с профилем пользователя
  final ProfileDto? profile;

  const UserDto({required this.id, required this.email, this.profile});
}
