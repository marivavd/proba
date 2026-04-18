import 'package:get/get.dart';

import '../entities/auth_session_entity.dart';

/// 29-03-2026
/// Артем
/// сервис для хранения данных авторизации
class AuthSessionStore extends GetxService {
  final _authSession = Rxn<AuthSessionEntity>();

  AuthSessionEntity? get authSession => _authSession.value;

  // сохранение данных авторизации, принимает данные авторизации
  void setAuthSession(AuthSessionEntity authSession) {
    _authSession.value = authSession;
  }

  // очистка сохраненныз данных авторизации
  void clearAuthSession() {
    _authSession.value = null;
  }
}
