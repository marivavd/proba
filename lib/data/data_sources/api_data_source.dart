import '../dto/dto.dart';
import 'package:query/query.dart';

/// 30-03-2026
/// Артем
/// класс источника данных для получения данных с API
class ApiDataSource {
  // Http клиент для запросов
  final QueryHttpClient _queryHttpClient;

  ApiDataSource({required QueryHttpClient queryHttpClient})
    : _queryHttpClient = queryHttpClient;

  Future<AuthDto> login({
    required String email,
    required String password,
  }) async {
    final response = await _queryHttpClient.login(email, password);
    final profile = await _queryHttpClient.getProfile(response.user.id);
    return _toAuthDto(response, profile: profile);
  }

  Future<AuthDto> register({
    required String email,
    required String password,
    required String nickname,
  }) async {
    final response = await _queryHttpClient.register(
      email,
      password,
      ProfileRequest(nickname: nickname),
    );
    return _toAuthDto(response);
  }

  Future<void> logout() => _queryHttpClient.logout();

  Future<ProfileDto?> getProfile(String userId) async {
    final response = await _queryHttpClient.getProfile(userId);
    if (response == null) {
      return null;
    }

    return ProfileDto(
      nickname: response.nickname,
      avatar: response.avatar,
      emailVisibility: response.emailVisibility,
    );
  }

  Future<List<GameDto>> getAllGames() async {
    final responses = await _queryHttpClient.getAllGames();
    return responses
        .map(
          (response) => GameDto(
            id: response.id ?? '',
            category: response.category,
            scheduledAt: response.scheduledAt,
            isFinished: response.isFinished,
          ),
        )
        .toList();
  }

  AuthDto _toAuthDto(AuthResponse response, {ProfileResponse? profile}) {
    final mappedProfile = profile ?? response.user.profile;

    return AuthDto(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
      expiresIn: response.expiresIn,
      tokenType: response.tokenType,
      user: UserDto(
        id: response.user.id,
        email: response.user.email,
        profile: mappedProfile == null
            ? null
            : ProfileDto(
                nickname: mappedProfile.nickname,
                avatar: mappedProfile.avatar,
                emailVisibility: mappedProfile.emailVisibility,
              ),
      ),
    );
  }
}
