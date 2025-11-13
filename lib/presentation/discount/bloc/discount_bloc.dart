import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/service/discount_service.dart';
import 'discount_event.dart';
import 'discount_state.dart';

class DiscountBloc extends Bloc<DiscountEvent, DiscountState> {
  DiscountBloc({DiscountService? discountService})
      : _discountService = discountService ?? DiscountService(),
        super(const DiscountInitial()) {
    on<DiscountFetch>(_onFetch);
    on<DiscountCreate>(_onCreate);
    on<DiscountUpdate>(_onUpdate);
    on<DiscountDelete>(_onDelete);
    on<DiscountReset>(_onReset);
  }

  final DiscountService _discountService;

  Future<void> _onFetch(
    DiscountFetch event,
    Emitter<DiscountState> emit,
  ) async {
    emit(const DiscountLoading());

    try {
      final result = await _discountService.getDiscounts(
        event.token,
        event.outletId,
      );

      result.fold(
        (error) {
          emit(DiscountFailed(message: error));
        },
        (discounts) {
          emit(DiscountSuccess(discounts: discounts));
        },
      );
    } catch (e) {
      emit(DiscountFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onCreate(
    DiscountCreate event,
    Emitter<DiscountState> emit,
  ) async {
    emit(const DiscountOperationLoading());

    try {
      final result = await _discountService.createDiscount(
        event.token,
        event.outletId,
        name: event.name,
        type: event.type,
        value: event.value,
        note: event.note,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(DiscountOperationFailed(message: error));
        },
        (discount) {
          emit(DiscountOperationSuccess(
            discount: discount,
            message: 'Diskon berhasil dibuat',
          ));
        },
      );
    } catch (e) {
      emit(DiscountOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onUpdate(
    DiscountUpdate event,
    Emitter<DiscountState> emit,
  ) async {
    emit(const DiscountOperationLoading());

    try {
      final result = await _discountService.updateDiscount(
        event.token,
        event.outletId,
        event.discountId,
        name: event.name,
        type: event.type,
        value: event.value,
        note: event.note,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(DiscountOperationFailed(message: error));
        },
        (discount) {
          emit(DiscountOperationSuccess(
            discount: discount,
            message: 'Diskon berhasil diperbarui',
          ));
        },
      );
    } catch (e) {
      emit(DiscountOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onDelete(
    DiscountDelete event,
    Emitter<DiscountState> emit,
  ) async {
    emit(const DiscountOperationLoading());

    try {
      final result = await _discountService.deleteDiscount(
        event.token,
        event.outletId,
        event.discountId,
      );

      result.fold(
        (error) {
          emit(DiscountOperationFailed(message: error));
        },
        (success) {
          emit(const DiscountOperationSuccess(
            message: 'Diskon berhasil dihapus',
          ));
        },
      );
    } catch (e) {
      emit(DiscountOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onReset(
    DiscountReset event,
    Emitter<DiscountState> emit,
  ) async {
    emit(const DiscountInitial());
  }

  @override
  Future<void> close() {
    _discountService.dispose();
    return super.close();
  }
}