import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/error_handler.dart';

typedef Result<T> = Either<Failure, T>;
typedef FutureResult<T> = Future<Result<T>>;

FutureResult<T> guard<T>(Future<T> Function() run) async {
  try {
    return Right(await run());
  } catch (error) {
    return Left(ErrorHandler.fromException(error));
  }
}

Result<T> guardSync<T>(T Function() run) {
  try {
    return Right(run());
  } catch (error) {
    return Left(ErrorHandler.fromException(error));
  }
}

extension EitherFailureX<R> on Either<Failure, R> {
  Failure? get failureOrNull => fold((failure) => failure, (_) => null);

  R? get valueOrNull => fold((_) => null, (value) => value);
}
