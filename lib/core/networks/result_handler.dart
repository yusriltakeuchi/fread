import 'package:dartz/dartz.dart';
import 'package:fread/core/networks/failure.dart';

export 'package:fread/core/networks/failure.dart';

typedef Result<T> = Either<Failure, T>;
typedef FutureResult<T> = Future<Result<T>>;

extension EitherFailureX<R> on Either<Failure, R> {
  Failure? get failureOrNull => fold((failure) => failure, (_) => null);

  R? get valueOrNull => fold((_) => null, (value) => value);
}
