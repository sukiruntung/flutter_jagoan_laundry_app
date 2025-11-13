import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/service/auth_service.dart';
import '../../../data/service/order_list_service.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc({OrderListService? orderListService, AuthService? authService})
    : _orderListService = orderListService ?? OrderListService(),
      _authService = authService ?? AuthService(),
      super(const SearchState()) {
    on<SearchFetch>(_onSearchOrders);
    on<SearchReset>(_onReset);
  }

  final OrderListService _orderListService;
  final AuthService _authService;

  String? _token;

  Future<void> _onSearchOrders(
    SearchFetch event,
    Emitter<SearchState> emit,
  ) async {
    if (event.showLoading) {
      emit(
        state.copyWith(
          isLoading: true,
          message: null,
          error: null,
          query: event.query,
        ),
      );
    } else {
      emit(state.copyWith(message: null, error: null, query: event.query));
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

    final result = await _orderListService.searchOrders(
      token: token,
      outletId: event.outletId,
      query: event.query,
      page: event.page,
    );

    print('SearchBloc result: $result'); // Debug log

    result.fold(
      (error) {
        print('SearchBloc error: $error'); // Debug log
        emit(state.copyWith(isLoading: false, error: error));
      },
      (orderResponse) {
        print(
          'SearchBloc success: ${orderResponse.data.data.length} orders found',
        ); // Debug log
        final fetchedOrders = orderResponse.data.data;
        final links = orderResponse.data.links;
        final meta = orderResponse.data.meta;

        final updatedOrders = event.reset
            ? fetchedOrders
            : [...state.orders, ...fetchedOrders];

        final hasMore = meta.currentPage < meta.lastPage;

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

  Future<void> _onReset(SearchReset event, Emitter<SearchState> emit) async {
    emit(const SearchState());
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
    _orderListService.dispose();
    _authService.dispose();
    return super.close();
  }
}
