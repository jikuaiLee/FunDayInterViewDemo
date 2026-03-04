class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException(this.message, {this.statusCode});

  @override
  String toString() => 'ServerException: $message (code: $statusCode)';
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = '網路連線失敗']);

  @override
  String toString() => message;
}

class DownloadException implements Exception {
  final String message;
  DownloadException(this.message);

  @override
  String toString() => message;
}
