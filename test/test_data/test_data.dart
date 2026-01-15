import 'package:dio/dio.dart';
import 'package:yb_sekuritas_technical_test/core/errors/exceptions.dart';
import 'package:yb_sekuritas_technical_test/core/errors/failure.dart';

const tFailure = Failure(message: 'Internal Error Occured', statusCode: 500);

const tServerFailure = ServerFailure(
  message: 'Server Error Occured',
  statusCode: 500,
);
const tNetworkFailure = NetworkFailure(
  message: 'Network Error Occured',
  statusCode: 500,
);
const tCacheFailure = CacheFailure(
  message: 'Cache Error Occured',
  statusCode: 500,
);

const tInternalException = InternalException(
  message: 'Internal Error Occured',
  code: 500,
);

const tServerException = ServerException(
  message: 'Server Error Occured',
  code: 500,
);
const tNetworkException = NetworkException(
  message: 'Network Error Occured',
  code: 500,
);
const tCacheException = CacheException(
  message: 'Cache Error Occured',
  code: 500,
);

Response tDioResponse<T>(T data) =>
    Response(requestOptions: RequestOptions(), data: data, statusCode: 200);
