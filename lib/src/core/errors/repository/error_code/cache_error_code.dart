enum CacheErrorCode {
  keyNotFound,
  readFailed,
  writeFailed,
  deleteFailed,
  expired,
  serializeFailed,
  deserializeFailed,
}

extension CacheErrorCodeExt on CacheErrorCode {
  String get code {
    return switch (this) {
      CacheErrorCode.keyNotFound => 'CACHE-KEY-NOT-FOUND',
      CacheErrorCode.readFailed => 'CACHE-READ-FAILED',
      CacheErrorCode.writeFailed => 'CACHE-WRITE-FAILED',
      CacheErrorCode.deleteFailed => 'CACHE-DELETE-FAILED',
      CacheErrorCode.expired => 'CACHE-EXPIRED',
      CacheErrorCode.serializeFailed => 'CACHE-SERIALIZE-FAILED',
      CacheErrorCode.deserializeFailed => 'CACHE-DESERIALIZE-FAILED',
    };
  }

  String get description {
    return switch (this) {
      CacheErrorCode.keyNotFound => 'Cache key not found',
      CacheErrorCode.readFailed => 'Failed to read cache',
      CacheErrorCode.writeFailed => 'Failed to write cache',
      CacheErrorCode.deleteFailed => 'Failed to delete cache',
      CacheErrorCode.expired => 'Cache expired',
      CacheErrorCode.serializeFailed => 'Failed to serialize cache',
      CacheErrorCode.deserializeFailed => 'Failed to deserialize cache',
    };
  }
}
