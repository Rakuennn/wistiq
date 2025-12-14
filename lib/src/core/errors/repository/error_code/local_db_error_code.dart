enum LocalDbErrorCode {
  openFailed,
  boxNotFound,
  readFailed,
  writeFailed,
  updateFailed,
  deleteFailed,
  corruptData,
  migrationFailed,
  permissionDenied,
}

extension LocalDbErrorCodeToString on LocalDbErrorCode {
  String get code {
    switch (this) {
      case LocalDbErrorCode.openFailed:
        return 'LDB-001';
      case LocalDbErrorCode.boxNotFound:
        return 'LDB-002';
      case LocalDbErrorCode.readFailed:
        return 'LDB-003';
      case LocalDbErrorCode.writeFailed:
        return 'LDB-004';
      case LocalDbErrorCode.updateFailed:
        return 'LDB-005';
      case LocalDbErrorCode.deleteFailed:
        return 'LDB-006';
      case LocalDbErrorCode.corruptData:
        return 'LDB-007';
      case LocalDbErrorCode.migrationFailed:
        return 'LDB-008';
      case LocalDbErrorCode.permissionDenied:
        return 'LDB-009';
    }
  }

  String get description {
    switch (this) {
      case LocalDbErrorCode.openFailed:
        return 'Failed to open database';
      case LocalDbErrorCode.boxNotFound:
        return 'Box not found';
      case LocalDbErrorCode.readFailed:
        return 'Failed to read data';
      case LocalDbErrorCode.writeFailed:
        return 'Failed to write data';
      case LocalDbErrorCode.updateFailed:
        return 'Failed to update data';
      case LocalDbErrorCode.deleteFailed:
        return 'Failed to delete data';
      case LocalDbErrorCode.corruptData:
        return 'Corrupt data';
      case LocalDbErrorCode.migrationFailed:
        return 'Migration failed';
      case LocalDbErrorCode.permissionDenied:
        return 'Permission denied';
    }
  }
}
