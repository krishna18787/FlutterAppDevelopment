class AppFailure {
  const AppFailure({required this.message, this.code, this.debugMessage});

  final String message;
  final String? code;
  final String? debugMessage;

  @override
  String toString() {
    return 'AppFailure(message: $message, code: $code, debugMessage: $debugMessage)';
  }
}
