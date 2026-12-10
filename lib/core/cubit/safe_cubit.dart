import 'package:flutter_bloc/flutter_bloc.dart';

/// Lifecycle-safe [Cubit] that never emits after [close].
abstract class SafeCubit<T> extends Cubit<T> {
  SafeCubit(super.initialState);

  bool _closed = false;

  @override
  void emit(T state) {
    if (!_closed) super.emit(state);
  }

  @override
  Future<void> close() {
    _closed = true;
    return super.close();
  }
}
