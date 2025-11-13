import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/datasource/auth_local_datasource.dart';
import '../../../data/model/payment_request_model.dart';
import '../../../data/service/payment_service.dart';
import '../../../core/services/revenue_update_service.dart';
import 'payment_event.dart';
import 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentService _paymentService;
  final AuthLocalDatasource _authLocalDatasource;
  final RevenueUpdateService _revenueUpdateService;

  PaymentBloc({
    PaymentService? paymentService,
    AuthLocalDatasource? authLocalDatasource,
    RevenueUpdateService? revenueUpdateService,
  })  : _paymentService = paymentService ?? PaymentService(),
        _authLocalDatasource = authLocalDatasource ?? AuthLocalDatasource(),
        _revenueUpdateService = revenueUpdateService ?? RevenueUpdateService(),
        super(const PaymentState()) {
    on<PaymentPayOrder>(_onPayOrder);
    on<PaymentReset>(_onReset);
  }

  Future<void> _onPayOrder(PaymentPayOrder event, Emitter<PaymentState> emit) async {
    emit(state.copyWith(isLoading: true, error: null, message: null));

    try {
      // Get token from local storage
      final authDataResult = await _authLocalDatasource.getAuthData();

      if (authDataResult.isLeft()) {
        final error = authDataResult.fold((l) => l, (r) => '');
        emit(state.copyWith(
          isLoading: false,
          error: 'User not authenticated: $error',
        ));
        return;
      }

      final authData = authDataResult.getOrElse(() => throw Exception('No auth data'));

      final request = PaymentRequestModel(
        paymentMethodId: event.paymentMethodId,
        amount: event.amount,
      );

      final result = await _paymentService.payOrder(
        token: authData.token,
        outletId: event.outletId,
        orderId: event.orderId,
        request: request,
      );

      if (result.isLeft()) {
        final error = result.fold((l) => l, (r) => '');
        emit(state.copyWith(
          isLoading: false,
          error: error,
        ));
      } else {
        final orderResponse = result.getOrElse(() => throw Exception('No order response'));
        emit(state.copyWith(
          isLoading: false,
          order: orderResponse.data,
          message: 'Pembayaran berhasil diproses',
        ));

        // Trigger revenue update when payment is successful
        _revenueUpdateService.triggerRevenueUpdate();
      }
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Gagal memproses pembayaran: ${e.toString()}',
      ));
    }
  }

  void _onReset(PaymentReset event, Emitter<PaymentState> emit) {
    emit(const PaymentState());
  }
}