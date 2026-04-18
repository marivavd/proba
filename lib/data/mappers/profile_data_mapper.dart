import '../../domain/entities/entities.dart';
import '../dto/dto.dart';

/// 30-03-2026
/// Артем
/// экстеншн для преобразования DTO модели профиля в Entity пользователя
extension ProfileDtoDataMapper on ProfileDto {
  // метод преобразования DTO, возвращающий Entity
  AuthUserEntity toAuthUserEntity({
    // id пользователя
    required String id,
    // email пользователя
    required String email,
    // запасное имя
    required String fallbackNickname,
  }) {
    return AuthUserEntity(
      id: id,
      email: email,
      nickname: nickname.isNotEmpty ? nickname : fallbackNickname,
      avatarUrl: avatar,
      emailVisibility: emailVisibility,
    );
  }
}
