import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/order_response_model.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/service/order_list_service.dart';
import 'order_list_event.dart';
import 'order_list_state.dart';

class OrderListBloc extends Bloc<OrderListEvent, OrderListState> {
  OrderListBloc({OrderListService? orderListService, AuthService? authService})
    : _orderListService = orderListService ?? OrderListService(),
      _authService = authService ?? AuthService(),
      super(const OrderListState()) {
    on<OrderListFetch>(_onFetchOrders);
    on<OrderListReset>(_onReset);
  }

  final OrderListService _orderListService;
  final AuthService _authService;

  String? _token;
  int? _outletId;
  String? _latestTab;

  Future<void> _onFetchOrders(
    OrderListFetch event,
    Emitter<OrderListState> emit,
  ) async {
    _outletId = event.outletId;
    _latestTab = event.tab;

    if (event.showLoading) {
      emit(state.copyWith(isLoading: true, message: null, error: null));
    } else {
      emit(state.copyWith(message: null, error: null));
    }

    final token = await _ensureToken();
    if (token == null || token.isEmpty) {
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Token tidak ditemukan. Silakan login ulang.',
        ),
      );
      return;
    }

    final result = await _orderListService.getOrderList(
      token: token,
      outletId: event.outletId,
      tab: event.tab,
      page: event.page,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, error: error));
      },
      (orderResponse) {
        final fetchedOrders = orderResponse.data.data;
        final links = orderResponse.data.links;
        final meta = orderResponse.data.meta;

        final updatedOrders = event.reset
            ? fetchedOrders
            : [...state.orders, ...fetchedOrders];

        final hasMore = links.next != null && meta.currentPage < meta.lastPage;
        debugPrint(hasMore.toString());
        emit(
          state.copyWith(
            isLoading: false,
            orders: updatedOrders,
            links: links,
            meta: meta,
            hasMore: hasMore,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _onReset(
    OrderListReset event,
    Emitter<OrderListState> emit,
  ) async {
    emit(const OrderListState());
    _token = null;
    _outletId = null;
    _latestTab = null;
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
    _orderListService.dispose();
    _authService.dispose();
    return super.close();
  }
}
