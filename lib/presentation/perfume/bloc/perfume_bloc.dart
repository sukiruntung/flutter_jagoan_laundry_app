import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/model/perfume_model.dart';
import '../../../data/service/perfume_service.dart';
import 'perfume_event.dart';
import 'perfume_state.dart';

class PerfumeBloc extends Bloc<PerfumeEvent, PerfumeState> {
  PerfumeBloc({PerfumeService? perfumeService})
      : _perfumeService = perfumeService ?? PerfumeService(),
        super(const PerfumeInitial()) {
    on<PerfumeFetch>(_onFetch);
    on<PerfumeCreate>(_onCreate);
    on<PerfumeUpdate>(_onUpdate);
    on<PerfumeDelete>(_onDelete);
    on<PerfumeReset>(_onReset);
  }

  final PerfumeService _perfumeService;

  Future<void> _onFetch(
    PerfumeFetch event,
    Emitter<PerfumeState> emit,
  ) async {
    emit(const PerfumeLoading());

    try {
      final result = await _perfumeService.getPerfumes(
        event.token,
        event.outletId,
      );

      result.fold(
        (error) {
          emit(PerfumeFailed(message: error));
        },
        (perfumes) {
          emit(PerfumeSuccess(perfumes: perfumes));
        },
      );
    } catch (e) {
      emit(PerfumeFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onCreate(
    PerfumeCreate event,
    Emitter<PerfumeState> emit,
  ) async {
    emit(const PerfumeOperationLoading());

    try {
      final result = await _perfumeService.createPerfume(
        event.token,
        event.outletId,
        name: event.name,
        note: event.note,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(PerfumeOperationFailed(message: error));
        },
        (perfume) {
          emit(PerfumeOperationSuccess(
            perfume: perfume,
            message: 'Parfum berhasil dibuat',
          ));
        },
      );
    } catch (e) {
      emit(PerfumeOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onUpdate(
    PerfumeUpdate event,
    Emitter<PerfumeState> emit,
  ) async {
    emit(const PerfumeOperationLoading());

    try {
      final result = await _perfumeService.updatePerfume(
        event.token,
        event.outletId,
        event.perfumeId,
        name: event.name,
        note: event.note,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(PerfumeOperationFailed(message: error));
        },
        (perfume) {
          emit(PerfumeOperationSuccess(
            perfume: perfume,
            message: 'Parfum berhasil diperbarui',
          ));
        },
      );
    } catch (e) {
      emit(PerfumeOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onDelete(
    PerfumeDelete event,
    Emitter<PerfumeState> emit,
  ) async {
    emit(const PerfumeOperationLoading());

    try {
      final result = await _perfumeService.deletePerfume(
        event.token,
        event.outletId,
        event.perfumeId,
      );

      result.fold(
        (error) {
          emit(PerfumeOperationFailed(message: error));
        },
        (success) {
          emit(const PerfumeOperationSuccess(
            message: 'Parfum berhasil dihapus',
          ));
        },
      );
    } catch (e) {
      emit(PerfumeOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onReset(
    PerfumeReset event,
    Emitter<PerfumeState> emit,
  ) async {
    emit(const PerfumeInitial());
  }

  @override
  Future<void> close() {
    _perfumeService.dispose();
    return super.close();
  }
}