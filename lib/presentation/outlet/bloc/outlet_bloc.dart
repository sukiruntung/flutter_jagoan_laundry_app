import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/add_outlet_request_model.dart';
import '../../../data/model/outlet_model.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/service/outlet_service.dart';
import 'outlet_event.dart';
import 'outlet_state.dart';

class OutletBloc extends Bloc<OutletEvent, OutletState> {
  OutletBloc({OutletService? outletService, AuthService? authService})
    : _outletService = outletService ?? OutletService(),
      _authService = authService ?? AuthService(),
      super(const OutletState.initial()) {
    on<OutletCheckStatus>(_onCheckStatus);
    on<OutletLoadCached>(_onLoadCached);
    on<OutletFetchOutlets>(_onFetchOutlets);
    on<OutletAddOutlet>(_onAddOutlet);
    on<OutletSelectOutlet>(_onSelectOutlet);
    on<OutletReset>(_onReset);
  }

  final OutletService _outletService;
  final AuthService _authService;

  String? _token;
  List<OutletModel> _currentOutlets = <OutletModel>[];
  OutletModel? _activeOutlet;

  Future<void> _onCheckStatus(
    OutletCheckStatus event,
    Emitter<OutletState> emit,
  ) async {
    emit(const OutletState.loading());

    try {
      _token = event.token;
      final result = await _outletService.checkOutletStatus(event.token);

      result.fold(
        (error) {
          emit(OutletState.failed(error));
        },
        (outletStatus) {
          emit(OutletState.success(outletStatus));
          if (outletStatus.hasOutlets) {
            add(const OutletEvent.loadCached());
          }
        },
      );
    } catch (e) {
      emit(OutletState.failed('Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onLoadCached(
    OutletLoadCached event,
    Emitter<OutletState> emit,
  ) async {
    try {
      final cachedOutletsResult = await _outletService.getCachedOutlets();

      if (cachedOutletsResult.isLeft()) {
        final error = cachedOutletsResult.fold((l) => l, (r) => '');
        if (error.isNotEmpty) {
          emit(OutletState.failed(error));
        }
        return;
      }

      final outlets = cachedOutletsResult.getOrElse(() => <OutletModel>[]);
      final activeResult = await _outletService.getActiveOutlet();
      OutletModel? activeOutlet;
      activeResult.fold((_) => null, (value) => activeOutlet = value);

      if (activeOutlet == null && outlets.isNotEmpty) {
        activeOutlet = outlets.first;
        await _outletService.saveActiveOutlet(activeOutlet);
      }

      _currentOutlets = outlets;
      _activeOutlet = activeOutlet;

      emit(
        OutletState.listSuccess(
          outlets: _currentOutlets,
          activeOutlet: _activeOutlet,
        ),
      );
    } catch (e) {
      emit(
        OutletState.failed('Failed to load cached outlets: ${e.toString()}'),
      );
    }
  }

  Future<void> _onFetchOutlets(
    OutletFetchOutlets event,
    Emitter<OutletState> emit,
  ) async {
    final token = await _ensureToken(event.token);

    if (token == null || token.isEmpty) {
      emit(
        const OutletState.failed('Token tidak ditemukan. Silakan login ulang.'),
      );
      return;
    }

    if (event.showLoading) {
      emit(const OutletState.listLoading());
    }

    final fetchResult = await _outletService.fetchOutlets(token);

    await fetchResult.fold(
      (error) async {
        emit(OutletState.failed(error));

        if (_currentOutlets.isNotEmpty) {
          emit(
            OutletState.listSuccess(
              outlets: _currentOutlets,
              activeOutlet: _activeOutlet,
            ),
          );
        }
      },
      (outlets) async {
        _currentOutlets = outlets;

        final activeResult = await _outletService.getActiveOutlet();
        OutletModel? activeOutlet;
        activeResult.fold((_) => null, (value) => activeOutlet = value);

        if (activeOutlet != null) {
          _activeOutlet = outlets.firstWhere(
            (o) => o.id == activeOutlet!.id,
            orElse: () => activeOutlet!,
          );
        } else if (outlets.isNotEmpty) {
          _activeOutlet = outlets.first;
          await _outletService.saveActiveOutlet(_activeOutlet);
        } else {
          _activeOutlet = null;
          await _outletService.saveActiveOutlet(null);
        }

        emit(
          OutletState.listSuccess(
            outlets: _currentOutlets,
            activeOutlet: _activeOutlet,
          ),
        );
      },
    );
  }

  Future<void> _onAddOutlet(
    OutletAddOutlet event,
    Emitter<OutletState> emit,
  ) async {
    final token = await _ensureToken(event.token);

    if (token == null || token.isEmpty) {
      emit(
        const OutletState.failed('Token tidak ditemukan. Silakan login ulang.'),
      );
      return;
    }

    if (event.name.trim().isEmpty || event.address.trim().isEmpty) {
      emit(const OutletState.failed('Nama dan alamat outlet wajib diisi.'));
      return;
    }

    emit(const OutletState.listLoading());

    final request = AddOutletRequestModel(
      name: event.name,
      address: event.address,
      phone: event.phone,
    );

    final createResult = await _outletService.createOutlet(token, request);

    await createResult.fold(
      (error) async {
        emit(OutletState.failed(error));

        if (_currentOutlets.isNotEmpty) {
          emit(
            OutletState.listSuccess(
              outlets: _currentOutlets,
              activeOutlet: _activeOutlet,
            ),
          );
        }
      },
      (outlet) async {
        _currentOutlets = [
          ..._currentOutlets.where((existing) => existing.id != outlet.id),
          outlet,
        ];

        _activeOutlet = outlet;

        emit(
          OutletState.listSuccess(
            outlets: _currentOutlets,
            activeOutlet: _activeOutlet,
            message: 'Outlet berhasil dibuat',
            navigateToHome: true,
          ),
        );

        emit(
          OutletState.listSuccess(
            outlets: _currentOutlets,
            activeOutlet: _activeOutlet,
          ),
        );
      },
    );
  }

  Future<void> _onSelectOutlet(
    OutletSelectOutlet event,
    Emitter<OutletState> emit,
  ) async {
    _activeOutlet = event.outlet;

    _currentOutlets = _currentOutlets
        .map((outlet) => outlet.id == event.outlet.id ? event.outlet : outlet)
        .toList();

    await _outletService.saveActiveOutlet(_activeOutlet);

    emit(
      OutletState.listSuccess(
        outlets: _currentOutlets,
        activeOutlet: _activeOutlet,
        message: 'Outlet berhasil dipilih',
        navigateToHome: event.navigateToHome,
      ),
    );

    if (event.navigateToHome) {
      emit(
        OutletState.listSuccess(
          outlets: _currentOutlets,
          activeOutlet: _activeOutlet,
        ),
      );
    }
  }

  Future<void> _onReset(OutletReset event, Emitter<OutletState> emit) async {
    _token = null;
    _currentOutlets = <OutletModel>[];
    _activeOutlet = null;

    // Clear local storage to ensure fresh data on next fetch
    await _outletService.clearCache();

    emit(const OutletState.initial());
  }

  Future<String?> _ensureToken(String? tokenFromEvent) async {
    if (tokenFromEvent != null && tokenFromEvent.isNotEmpty) {
      _token = tokenFromEvent;
      return _token;
    }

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
    _outletService.dispose();
    _authService.dispose();
    return super.close();
  }
}
