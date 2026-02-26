
import 'package:dio/dio.dart';
import 'package:test_rightware/core/constants/constant.dart';
import 'package:test_rightware/core/error_handle/failure.dart';
import 'package:dartz/dartz.dart';

typedef FutureEither<T> = Future<Either<Failure, T>>;

Future<Either<Failure, T>> sendRequest<T>(Future<T> Function() call) async {
  try {
    final T result = await call();
    return Right(result);
  } on DioException catch (e) {
    if (e.type.name.contains('Timeout')) {
      return Left(InternetFailure());
    } else if ((e.response?.statusCode ?? 0) >= 500) {
      return Left(ServerFailure());
    } else if (e.response?.statusCode == 401 && e.requestOptions.headers['kAuthorization'] != null) {
      return Right(await call());
    } else if (e.response?.statusCode == 403 || e.response?.statusCode == 404) {
      return Left(ServerFailure(statusCode: e.response!.statusCode));
    } else if (e.response?.statusCode == 400) {
      return Left(HttpFailure('there_is_an_error_in_the_input'));
    }
    late final ErrorModel? errorModel;
    if (e.response?.data != null && e.response?.data is Map) {
      try {
        errorModel = ErrorModel.fromJson(e.response!.data);
      } on Exception catch (_) {}
    }
    return Left(
      HttpFailure(
        errorModel != null ? errorModel.message ?? kServerErrorMessage : kSomethingWentWrong,
        errorModel: errorModel,
      ),
    );
  }
}

String getErrorMessage(Failure error) {
  if (error is ServerFailure) {
    return kServerErrorMessage;
  } else if (error is InternetFailure) {
    return kInternetNotAvailable;
  } else if (error is HttpFailure) {
    if (error.errorModel?.message != null) return error.errorModel!.message!;
    return error.message;
  } else {
    return kErrorUnexpected;
  }
}





