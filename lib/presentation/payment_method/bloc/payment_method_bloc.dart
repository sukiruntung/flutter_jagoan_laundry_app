import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/service/payment_method_service.dart';
import 'payment_method_event.dart';
import 'payment_method_state.dart';

class PaymentMethodBloc extends Bloc<PaymentMethodEvent, PaymentMethodState> {
  PaymentMethodBloc({PaymentMethodService? paymentMethodService})
      : _paymentMethodService = paymentMethodService ?? PaymentMethodService(),
        super(const PaymentMethodInitial()) {
    on<PaymentMethodFetch>(_onFetch);
    on<PaymentMethodCreate>(_onCreate);
    on<PaymentMethodUpdate>(_onUpdate);
    on<PaymentMethodDelete>(_onDelete);
    on<PaymentMethodReset>(_onReset);
  }

  final PaymentMethodService _paymentMethodService;

  Future<void> _onFetch(
    PaymentMethodFetch event,
    Emitter<PaymentMethodState> emit,
  ) async {
    emit(const PaymentMethodLoading());

    try {
      final result = await _paymentMethodService.getPaymentMethods(
        event.token,
        event.outletId,
      );

      result.fold(
        (error) {
          emit(PaymentMethodFailed(message: error));
        },
        (paymentMethods) {
          emit(PaymentMethodSuccess(paymentMethods: paymentMethods));
        },
      );
    } catch (e) {
      emit(PaymentMethodFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onCreate(
    PaymentMethodCreate event,
    Emitter<PaymentMethodState> emit,
  ) async {
    emit(const PaymentMethodOperationLoading());

    try {
      final result = await _paymentMethodService.createPaymentMethod(
        event.token,
        event.outletId,
        event.request,
      );

      result.fold(
        (error) {
          emit(PaymentMethodOperationFailed(message: error));
        },
        (paymentMethod) {
          emit(PaymentMethodOperationSuccess(
            paymentMethod: paymentMethod,
            message: 'Metode pembayaran berhasil dibuat',
          ));
        },
      );
    } catch (e) {
      emit(PaymentMethodOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onUpdate(
    PaymentMethodUpdate event,
    Emitter<PaymentMethodState> emit,
  ) async {
    emit(const PaymentMethodOperationLoading());

    try {
      final result = await _paymentMethodService.updatePaymentMethod(
        event.token,
        event.outletId,
        event.paymentMethodId,
        event.request,
      );

      result.fold(
        (error) {
          emit(PaymentMethodOperationFailed(message: error));
        },
        (paymentMethod) {
          emit(PaymentMethodOperationSuccess(
            paymentMethod: paymentMethod,
            message: 'Metode pembayaran berhasil diperbarui',
          ));
        },
      );
    } catch (e) {
      emit(PaymentMethodOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onDelete(
    PaymentMethodDelete event,
    Emitter<PaymentMethodState> emit,
  ) async {
    emit(const PaymentMethodOperationLoading());

    try {
      final result = await _paymentMethodService.deletePaymentMethod(
        event.token,
        event.outletId,
        event.paymentMethodId,
      );

      result.fold(
        (error) {
          emit(PaymentMethodOperationFailed(message: error));
        },
        (success) {
          emit(const PaymentMethodOperationSuccess(
            message: 'Metode pembayaran berhasil dihapus',
          ));
        },
      );
    } catch (e) {
      emit(PaymentMethodOperationFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onReset(
    PaymentMethodReset event,
    Emitter<PaymentMethodState> emit,
  ) async {
    emit(const PaymentMethodInitial());
  }

  @override
  Future<void> close() {
    _paymentMethodService.dispose();
    return super.close();
  }
}