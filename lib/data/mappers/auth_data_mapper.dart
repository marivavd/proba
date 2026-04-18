import '../../domain/entities/entities.dart';
import '../dto/dto.dart';

/// 30-03-2026
/// Артем
/// экстеншн для преобразования DTO модели авторизации в Entity авторизации
extension AuthDtoDataMapper on AuthDto {
  // метод преобразования DTO, возвращающий Entity
  AuthSessionEntity toAuthSessionEntity() {
    final profile = user.profile;

    return AuthSessionEntity(
      accessToken: accessToken,
      refreshToken: refreshToken,
      expiresIn: expiresIn,
      tokenType: tokenType,
      user: AuthUserEntity(
        id: user.id,
        email: user.email,
        nickname: profile?.nickname ?? user.email,
        avatarUrl: profile?.avatar,
        emailVisibility: profile?.emailVisibility,
      ),
    );
  }
}
