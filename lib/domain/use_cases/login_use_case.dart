import '../entities/auth_session_entity.dart';
import '../repositories/repositories.dart';
import '../services/auth_session_store.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// юзкейс для вызова авторизации
class LoginUseCase with CustomLogger {
  // репозитоий с запросами авторизации
  final AuthRepository _authRepository;

  // сервис хранения данных об авторизации
  final AuthSessionStore _authSessionStore;

  LoginUseCase({
    required AuthRepository authRepository,
    required AuthSessionStore authSessionStore,
  }) : _authRepository = authRepository,
       _authSessionStore = authSessionStore;

  // метод вызова юзкейса, возвращающий Entity с данными об авторизации
  Future<AuthSessionEntity> call({
    // email пользователя
    required String email,
    // пароль пользователя
    required String password,
  }) async {
    logInfo('Running login use case for $email');
    final authSession = await _authRepository.login(
      email: email,
      password: password,
    );
    _authSessionStore.setAuthSession(authSession);
    logDebug(
      'Login use case completed successfully for ${authSession.user.id}',
    );
    return authSession;
  }
}
