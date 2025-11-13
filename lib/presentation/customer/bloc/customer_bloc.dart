import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/add_customer_request_model.dart';
import '../../../data/model/customer_model.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/service/customer_service.dart';
import 'customer_event.dart';
import 'customer_state.dart';

class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  CustomerBloc({CustomerService? customerService, AuthService? authService})
    : _customerService = customerService ?? CustomerService(),
      _authService = authService ?? AuthService(),
      super(const CustomerState()) {
    on<CustomerFetch>(_onFetchCustomers);
    on<CustomerAdd>(_onAddCustomer);
    on<CustomerReset>(_onReset);
  }

  final CustomerService _customerService;
  final AuthService _authService;

  String? _token;
  int? _outletId;
  String? _latestSearch;
  bool? _latestIsActive;
  int _latestPerPage = 15;

  Future<void> _onFetchCustomers(
    CustomerFetch event,
    Emitter<CustomerState> emit,
  ) async {
    _outletId = event.outletId;
    _latestSearch = event.search;
    _latestIsActive = event.isActive;
    _latestPerPage = event.perPage;

    if (event.showLoading) {
      emit(
        state.copyWith(
          isLoading: true,
          message: null,
          error: null,
          isSearching: event.search?.isNotEmpty ?? false,
        ),
      );
    } else {
      emit(
        state.copyWith(
          message: null,
          error: null,
          isSearching: event.search?.isNotEmpty ?? false,
        ),
      );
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

    final result = await _customerService.fetchCustomers(
      token: token,
      outletId: event.outletId,
      search: event.search,
      perPage: event.perPage,
      page: event.page,
      isActive: event.isActive,
    );

    result.fold(
      (error) {
        emit(
          state.copyWith(
            isLoading: false,
            error: error,
          ),
        );
      },
      (customerResponse) {
        final pagination = customerResponse.meta.pagination;
        final fetchedCustomers = customerResponse.data;

        final updatedCustomers = event.reset
            ? fetchedCustomers
            : [...state.customers, ...fetchedCustomers];

        final hasMore = pagination.currentPage < pagination.lastPage;

        emit(
          state.copyWith(
            isLoading: false,
            customers: updatedCustomers,
            pagination: pagination,
            hasMore: hasMore,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _onAddCustomer(
    CustomerAdd event,
    Emitter<CustomerState> emit,
  ) async {
    if (event.name.trim().isEmpty || event.phone.trim().isEmpty) {
      emit(
        state.copyWith(
          error: 'Nama dan nomor telepon wajib diisi.',
        ),
      );
      return;
    }

    final token = await _ensureToken();
    final outletId = event.outletId;

    if (token == null || token.isEmpty || outletId == 0) {
      emit(
        state.copyWith(
          error: 'Token atau outlet tidak valid. Silakan coba lagi.',
        ),
      );
      return;
    }

    emit(state.copyWith(isSubmitting: true, message: null, error: null));

    final request = AddCustomerRequestModel(
      name: event.name,
      phone: event.phone,
      email: event.email,
      address: event.address,
      isActive: event.isActive,
    );

    final result = await _customerService.addCustomer(
      token: token,
      outletId: outletId,
      request: request,
    );

    result.fold(
      (error) {
        emit(state.copyWith(isSubmitting: false, error: error));
      },
      (customer) {
        final filteredCustomers = state.customers
            .where((existing) => existing.id != customer.id)
            .toList();
        final updatedCustomers = [customer, ...filteredCustomers];

        CustomerPagination? updatedPagination;
        if (state.pagination != null) {
          final current = state.pagination!;
          updatedPagination = CustomerPagination(
            currentPage: current.currentPage,
            lastPage: current.lastPage,
            perPage: current.perPage,
            total: current.total + 1,
          );
        }

        emit(
          state.copyWith(
            isSubmitting: false,
            customers: updatedCustomers,
            pagination: updatedPagination ?? state.pagination,
            message: 'Pelanggan berhasil ditambahkan',
            error: null,
          ),
        );

        if (_outletId != null) {
          add(CustomerEvent.fetch(
            outletId: _outletId!,
            search: _latestSearch,
            perPage: _latestPerPage,
            isActive: _latestIsActive,
            showLoading: false,
            reset: true,
          ));
        }
      },
    );
  }

  Future<void> _onReset(
    CustomerReset event,
    Emitter<CustomerState> emit,
  ) async {
    emit(const CustomerState());
    _token = null;
    _outletId = null;
    _latestSearch = null;
    _latestIsActive = null;
    _latestPerPage = 15;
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
    _customerService.dispose();
    _authService.dispose();
    return super.close();
  }
}
