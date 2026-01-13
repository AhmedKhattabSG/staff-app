import 'package:dio/dio.dart';
import 'package:staff_attendance/core/network/errors/error_model.dart';

//!ServerException
class ServerException implements Exception {
  final ErrorModel errorModel;
  ServerException(this.errorModel);
}
//!CacheExeption
class CacheExeption implements Exception {
  final String errorMessage;
  CacheExeption({required this.errorMessage});
}

class BadCertificateException extends ServerException {
  BadCertificateException(super.errorModel);
}

class ConnectionTimeoutException extends ServerException {
  ConnectionTimeoutException(super.errorModel);
}

class BadResponseException extends ServerException {
  BadResponseException(super.errorModel);
}

class ReceiveTimeoutException extends ServerException {
  ReceiveTimeoutException(super.errorModel);
}

class ConnectionErrorException extends ServerException {
  ConnectionErrorException(super.errorModel);
}

class SendTimeoutException extends ServerException {
  SendTimeoutException(super.errorModel);
}

class UnauthorizedException extends ServerException {
  UnauthorizedException(super.errorModel);
}

class ForbiddenException extends ServerException {
  ForbiddenException(super.errorModel);
}

class NotFoundException extends ServerException {
  NotFoundException(super.errorModel);
}

class CofficientException extends ServerException {
  CofficientException(super.errorModel);
}

class CancelException extends ServerException {
  CancelException(super.errorModel);
}

class UnknownException extends ServerException {
  UnknownException(super.errorModel);
}

ServerException handleDioException(DioException e) {
  if (e.response != null && e.response!.data is Map<String, dynamic>) {
    final errorModel = ErrorModel.fromJson(e.response!.data);
    
    switch (e.type) {
      case DioExceptionType.connectionError:
        return ConnectionErrorException(errorModel);
      case DioExceptionType.badCertificate:
        return BadCertificateException(errorModel);
      case DioExceptionType.connectionTimeout:
        return ConnectionTimeoutException(errorModel);
      case DioExceptionType.receiveTimeout:
        return ReceiveTimeoutException(errorModel);
      case DioExceptionType.sendTimeout:
        return SendTimeoutException(errorModel);
      case DioExceptionType.badResponse:
        switch (e.response?.statusCode) {
          case 400:
            return BadResponseException(errorModel);
          case 401:
            return UnauthorizedException(errorModel);
          case 403:
            return ForbiddenException(errorModel);
          case 404:
            return NotFoundException(errorModel);
          case 409:
            return CofficientException(errorModel);
          case 504:
            return BadResponseException(errorModel);
          default:
            return BadResponseException(errorModel);
        }
      case DioExceptionType.cancel:
        return CancelException(ErrorModel(errorMessage: "Request was cancelled."));
      case DioExceptionType.unknown:
        return UnknownException(ErrorModel(errorMessage: "An unknown error occurred."));
      default:
        return UnknownException(ErrorModel(errorMessage: "Unexpected error."));
    }
  } else {
    return UnknownException(ErrorModel(errorMessage: "Unknown response error."));
  }
}

