import '../entities/auth_session_entity.dart';
import '../repositories/repositories.dart';
import '../services/auth_session_store.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// юзкейс для получения профиля нынешнего пользователя
class GetCurrentUserProfileUseCase with CustomLogger {
  // репозиторий с запросами профиля
  final ProfileRepository _profileRepository;
  // сервис хранения данных об авторизации
  final AuthSessionStore _authSessionStore;

  GetCurrentUserProfileUseCase({
    required ProfileRepository profileRepository,
    required AuthSessionStore authSessionStore,
  }) : _profileRepository = profileRepository,
       _authSessionStore = authSessionStore;

  // функция для вызова юзкейса, возвращает Entity сессии авторизации
  Future<AuthSessionEntity?> call() async {
    final authSession = _authSessionStore.authSession;
    if (authSession == null) {
      logInfo('Skipping profile request because auth session is missing');
      return null;
    }

    logInfo('Starting profile request for user ${authSession.user.id}');
    final profile = await _profileRepository.getProfile(
      authSession.user.id,
      fallbackUser: authSession.user,
    );
    final updatedSession = authSession.copyWith(
      user: profile ?? authSession.user,
    );
    _authSessionStore.setAuthSession(updatedSession);
    logDebug(
      'Profile request completed successfully for user ${authSession.user.id}',
    );
    return updatedSession;
  }
}
