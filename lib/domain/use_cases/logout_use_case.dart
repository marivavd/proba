import '../repositories/repositories.dart';
import '../services/auth_session_store.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// юзкейс для вызова выхода из аккаунта
class LogoutUseCase with CustomLogger {
  // репозиторий с запросами авторизации
  final AuthRepository _authRepository;
  // хранилище данных авторизации
  final AuthSessionStore _authSessionStore;

  LogoutUseCase({
    required AuthRepository authRepository,
    required AuthSessionStore authSessionStore,
  }) : _authRepository = authRepository,
       _authSessionStore = authSessionStore;

  // функция для вызова юзкейса
  Future<void> call() async {
    logInfo('Running logout use case');
    await _authRepository.logout();
    _authSessionStore.clearAuthSession();
    logDebug('Logout use case completed successfully');
  }
}
