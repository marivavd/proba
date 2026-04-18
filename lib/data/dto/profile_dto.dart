/// 30-03-2026
/// Артем
/// класс DTO модели для хранения данных о профиле
class ProfileDto {
  // никнейм пользователя
  final String nickname;

  // аватар пользователя
  final String? avatar;

  // виден ли email пользователя
  final bool? emailVisibility;

  const ProfileDto({required this.nickname, this.avatar, this.emailVisibility});
}
