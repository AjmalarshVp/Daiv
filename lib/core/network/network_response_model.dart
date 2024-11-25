class NetworkResponseModel<T> {
  final bool error;
  final String? errorType;
  final String message;
  final int code;
  final T? body;

  NetworkResponseModel({
    this.error = false,
    this.errorType,
    required this.message,
    required this.code,
    this.body,
  });
}
