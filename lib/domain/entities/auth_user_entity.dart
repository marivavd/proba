/// 29-03-2026
/// Артем
/// Entity для хранения данных о пользователе
class AuthUserEntity {
  // id пользователя
  final String id;

  // email пользователя
  final String email;

  // никнейм пользователя
  final String nickname;

  // url аватара пользователя
  final String? avatarUrl;

  // виден ли email пользователя
  final bool? emailVisibility;

  const AuthUserEntity({
    required this.id,
    required this.email,
    required this.nickname,
    this.avatarUrl,
    this.emailVisibility,
  });

  AuthUserEntity copyWith({
    String? id,
    String? email,
    String? nickname,
    String? avatarUrl,
    bool? emailVisibility,
  }) {
    return AuthUserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      nickname: nickname ?? this.nickname,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      emailVisibility: emailVisibility ?? this.emailVisibility,
    );
  }
}
