class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = '網路連線失敗，請檢查網路設定']);

  @override
  String toString() => message;
}

class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException(this.message, {this.statusCode});

  @override
  String toString() =>
      statusCode != null ? '伺服器錯誤($statusCode): $message' : '伺服器錯誤: $message';
}

class DownloadException implements Exception {
  final String message;
  DownloadException(this.message);

  @override
  String toString() => '下載失敗: $message';
}
