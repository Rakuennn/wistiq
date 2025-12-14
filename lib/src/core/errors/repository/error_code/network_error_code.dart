enum NetworkErrorCode { timeout, connectionLost, httpClientError, httpServerError, sslError }

extension NetworkErrorCodeExt on NetworkErrorCode {
  String get code {
    return switch (this) {
      NetworkErrorCode.timeout => 'NET-TIMEOUT',
      NetworkErrorCode.connectionLost => 'NET-CONNECTION-LOST',
      NetworkErrorCode.httpClientError => 'NET-4XX',
      NetworkErrorCode.httpServerError => 'NET-5XX',
      NetworkErrorCode.sslError => 'NET-SSL-ERROR',
    };
  }

  String get description {
    return switch (this) {
      NetworkErrorCode.timeout => 'Request timed out',
      NetworkErrorCode.connectionLost => 'Network connection lost',
      NetworkErrorCode.httpClientError => 'HTTP client error',
      NetworkErrorCode.httpServerError => 'HTTP server error',
      NetworkErrorCode.sslError => 'SSL error',
    };
  }
}
