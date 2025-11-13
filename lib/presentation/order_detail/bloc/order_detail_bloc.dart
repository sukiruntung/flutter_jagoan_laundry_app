import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/service/auth_service.dart';
import '../../../data/service/order_service.dart';
import '../../../core/services/revenue_update_service.dart';
import 'order_detail_event.dart';
import 'order_detail_state.dart';

class OrderDetailBloc extends Bloc<OrderDetailEvent, OrderDetailState> {
  OrderDetailBloc({
    OrderService? orderService,
    AuthService? authService,
    RevenueUpdateService? revenueUpdateService,
  }) : _orderService = orderService ?? OrderService(),
       _authService = authService ?? AuthService(),
       _revenueUpdateService = revenueUpdateService ?? RevenueUpdateService(),
       super(const OrderDetailState()) {
    on<OrderDetailLoadOrder>(_onLoadOrder);
    on<OrderDetailUpdateStatus>(_onUpdateStatus);
    on<OrderDetailReset>(_onReset);
  }

  final OrderService _orderService;
  final AuthService _authService;
  final RevenueUpdateService _revenueUpdateService;

  String? _token;

  Future<void> _onLoadOrder(
    OrderDetailLoadOrder event,
    Emitter<OrderDetailState> emit,
  ) async {
    emit(
      state.copyWith(
        order: event.order,
        isLoading: false,
        error: null,
        message: null,
      ),
    );
  }

  Future<void> _onUpdateStatus(
    OrderDetailUpdateStatus event,
    Emitter<OrderDetailState> emit,
  ) async {
    // if (state.order == null) {
    //   emit(state.copyWith(
    //     error: 'Order tidak ditemukan',
    //   ));
    //   return;
    // }

    emit(state.copyWith(isUpdatingStatus: true, error: null, message: null));

    final token = await _ensureToken();
    if (token == null || token.isEmpty) {
      emit(
        state.copyWith(
          isUpdatingStatus: false,
          error: 'Token tidak ditemukan. Silakan login ulang.',
        ),
      );
      return;
    }

    final result = await _orderService.updateOrderStatus(
      token: token,
      outletId: event.outletId,
      orderId: event.orderId,
      status: event.status,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isUpdatingStatus: false, error: error));
      },
      (orderResponse) {
        emit(
          state.copyWith(
            isUpdatingStatus: false,
            order: orderResponse.data,
            message: orderResponse.message,
            error: null,
          ),
        );

        // Trigger revenue update when order status changes
        _revenueUpdateService.triggerRevenueUpdate();
      },
    );
  }

  Future<void> _onReset(
    OrderDetailReset event,
    Emitter<OrderDetailState> emit,
  ) async {
    emit(const OrderDetailState());
    _token = null;
  }

  Future<String?> _ensureToken() async {
    if (_token != null && _token!.isNotEmpty) {
      return _token;
    }

    final storedToken = await _authService.getAuthToken();
    if (storedToken != null && storedToken.isNotEmpty) {
      _token = storedToken;
      return _token;
    }

    return null;
  }

  @override
  Future<void> close() {
    _orderService.dispose();
    _authService.dispose();
    return super.close();
  }
}
