/// 30-03-2026
/// Артем
/// класс для отображения ошибки уровня domain
class DomainException implements Exception {
  // текст ошибки
  final String message;

  // при какой операции возникла ошибка
  final String operation;

  // какой Exception вызвал ошибку
  final Object? cause;

  const DomainException({
    required this.message,
    required this.operation,
    this.cause,
  });

  @override
  String toString() {
    return 'DomainException(message: $message, operation: $operation, cause: $cause)';
  }
}
