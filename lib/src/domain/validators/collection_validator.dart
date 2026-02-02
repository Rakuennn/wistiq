import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/src/core/errors/error_codes.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

class CollectionValidator {
  CollectionValidator._();

  static const int maxNameLength = AppConstants.collectionNameMaxLength;

  static Result<void, Failure> validateCollectionName(String name) {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      return Result.failure(ValidationFailure(ErrorCode.collectionNameEmpty));
    }

    if (trimmedName.length > maxNameLength) {
      return Result.failure(
        ValidationFailure(
          ErrorCode.collectionNameTooLong,
          devInfo: 'max: $maxNameLength, actual: ${trimmedName.length}',
        ),
      );
    }

    return Result.success(null);
  }
}
