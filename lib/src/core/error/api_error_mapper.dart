import 'dart:io';

import 'package:my_app/src/core/error/app_failure.dart';

final class ApiErrorMapper {
  const ApiErrorMapper._();

  static AppFailure map(
    Object error, {
    StackTrace? stackTrace,
    int? statusCode,
  }) {
    if (error is SocketException) {
      return const AppFailure(
        message: 'No internet connection. Please try again.',
        code: 'network_unavailable',
      );
    }

    if (error is HttpException) {
      return AppFailure(
        message: 'Server error occurred. Please try again later.',
        code: statusCode?.toString() ?? 'http_error',
        debugMessage: error.message,
      );
    }

    return AppFailure(
      message: 'Something went wrong. Please try again.',
      code: statusCode?.toString() ?? 'unknown',
      debugMessage: '$error\n$stackTrace',
    );
  }
}
