sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException() : super('Sessão expirada.');
}

final class InsufficientCreditsException extends AppException {
  const InsufficientCreditsException(super.message, this.balance);
  final int balance;
}

final class NotFoundException extends AppException {
  const NotFoundException() : super('Registro não encontrado.');
}

final class ValidationException extends AppException {
  const ValidationException(super.message, this.errors);
  final Map<String, List<String>> errors;
}

final class NetworkException extends AppException {
  const NetworkException() : super('Sem conexão com a internet.');
}

final class ServerException extends AppException {
  const ServerException() : super('Erro interno. Tente novamente.');
}
