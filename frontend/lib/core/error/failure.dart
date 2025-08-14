class Failure {
  final String message;
  final int code;

  const Failure({required this.message, required this.code});

  @override
  String toString() => 'Failure(message: $message, code: $code)';

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Failure &&
            runtimeType == other.runtimeType &&
            message == other.message &&
            code == other.code;
  }

  @override
  int get hashCode => message.hashCode ^ code.hashCode;
}
