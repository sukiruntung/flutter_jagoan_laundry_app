import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/order_request_model.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/service/order_service.dart';
import '../../../core/services/revenue_update_service.dart';
import 'checkout_event.dart';
import 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc({
    OrderService? orderService,
    AuthService? authService,
    RevenueUpdateService? revenueUpdateService,
  }) : _orderService = orderService ?? OrderService(),
       _authService = authService ?? AuthService(),
       _revenueUpdateService = revenueUpdateService ?? RevenueUpdateService(),
       super(const CheckoutState()) {
    on<CheckoutReset>(_onReset);
    on<CheckoutSelectCustomer>(_onSelectCustomer);
    on<CheckoutAddServiceItem>(_onAddServiceItem);
    on<CheckoutRemoveServiceItem>(_onRemoveServiceItem);
    on<CheckoutUpdateServiceItemQuantity>(_onUpdateServiceItemQuantity);
    on<CheckoutSelectPerfume>(_onSelectPerfume);
    on<CheckoutSelectDiscount>(_onSelectDiscount);
    on<CheckoutUpdateNotes>(_onUpdateNotes);
    on<CheckoutSubmitOrder>(_onSubmitOrder);
  }

  final OrderService _orderService;
  final AuthService _authService;
  final RevenueUpdateService _revenueUpdateService;

  String? _token;

  Future<void> _onReset(
    CheckoutReset event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(const CheckoutState());
    _token = null;
  }

  Future<void> _onSelectCustomer(
    CheckoutSelectCustomer event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(state.copyWith(selectedCustomer: event.customer));
  }

  Future<void> _onAddServiceItem(
    CheckoutAddServiceItem event,
    Emitter<CheckoutState> emit,
  ) async {
    final newItem = CheckoutServiceItem(
      serviceId: event.serviceId,
      serviceVariant: event.serviceVariant,
      quantity: event.quantity,
    );

    final existingIndex = state.serviceItems.indexWhere(
      (item) => item.serviceVariant.id == event.serviceVariant.id,
    );

    List<CheckoutServiceItem> updatedItems;
    if (existingIndex >= 0) {
      updatedItems = [...state.serviceItems];
      updatedItems[existingIndex] = updatedItems[existingIndex].copyWith(
        quantity: updatedItems[existingIndex].quantity + event.quantity,
      );
    } else {
      updatedItems = [...state.serviceItems, newItem];
    }

    emit(state.copyWith(serviceItems: updatedItems));
  }

  Future<void> _onRemoveServiceItem(
    CheckoutRemoveServiceItem event,
    Emitter<CheckoutState> emit,
  ) async {
    if (event.index >= 0 && event.index < state.serviceItems.length) {
      final updatedItems = [...state.serviceItems];
      updatedItems.removeAt(event.index);
      emit(state.copyWith(serviceItems: updatedItems));
    }
  }

  Future<void> _onUpdateServiceItemQuantity(
    CheckoutUpdateServiceItemQuantity event,
    Emitter<CheckoutState> emit,
  ) async {
    if (event.index >= 0 && event.index < state.serviceItems.length) {
      final updatedItems = [...state.serviceItems];
      if (event.quantity <= 0) {
        updatedItems.removeAt(event.index);
      } else {
        updatedItems[event.index] = updatedItems[event.index].copyWith(
          quantity: event.quantity,
        );
      }
      emit(state.copyWith(serviceItems: updatedItems));
    }
  }

  Future<void> _onSelectPerfume(
    CheckoutSelectPerfume event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(state.copyWith(selectedPerfume: event.perfume));
  }

  Future<void> _onSelectDiscount(
    CheckoutSelectDiscount event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(state.copyWith(selectedDiscount: event.discount));
  }

  Future<void> _onUpdateNotes(
    CheckoutUpdateNotes event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(state.copyWith(notes: event.notes));
  }

  Future<void> _onSubmitOrder(
    CheckoutSubmitOrder event,
    Emitter<CheckoutState> emit,
  ) async {
    // state.selectedDiscount;
    if (state.selectedCustomer == null) {
      emit(state.copyWith(error: 'Silakan pilih pelanggan terlebih dahulu'));
      return;
    }

    if (state.serviceItems.isEmpty) {
      emit(state.copyWith(error: 'Silakan tambahkan minimal satu layanan'));
      return;
    }

    emit(state.copyWith(isSubmitting: true, error: null, message: null));

    final token = await _ensureToken();
    if (token == null || token.isEmpty) {
      emit(
        state.copyWith(
          isSubmitting: false,
          error: 'Token tidak ditemukan. Silakan login ulang.',
        ),
      );
      return;
    }

    final items = state.serviceItems.map((item) {
      return OrderItemRequest(
        serviceId: item.serviceId,
        serviceVariantId: item.serviceVariant.id,
        qty: item.quantity.toInt(),
      );
    }).toList();

    final request = OrderRequestModel(
      customerName: state.selectedCustomer!.name,
      customerPhone: state.selectedCustomer!.phone,
      items: items,
      customerId: state.selectedCustomer!.id,
      discountId: state.selectedDiscount?.id,
      perfumeId: state.selectedPerfume?.id,
      notes: state.notes.isNotEmpty ? state.notes : null,
    );
    final result = await _orderService.createOrder(
      token: token,
      outletId: event.outletId,
      request: request,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isSubmitting: false, error: error));
      },
      (orderResponse) {
        emit(
          state.copyWith(
            isSubmitting: false,
            createdOrder: orderResponse.data,
            message: orderResponse.message,
            error: null,
          ),
        );

        // Trigger revenue update when new order is created
        _revenueUpdateService.triggerRevenueUpdate();
      },
    );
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
