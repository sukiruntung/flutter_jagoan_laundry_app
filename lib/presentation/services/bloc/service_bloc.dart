import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/model/service_model.dart';
import '../../../data/service/service_service.dart';
import 'service_event.dart';
import 'service_state.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  ServiceBloc({ServiceService? serviceService})
      : _serviceService = serviceService ?? ServiceService(),
        super(const ServiceInitial()) {
    on<ServiceFetchServices>(_onFetchServices);
    on<ServiceSearchServices>(_onSearchServices);
    on<ServiceReset>(_onReset);
    on<ServiceCreateService>(_onCreateService);
    on<ServiceCreateVariant>(_onCreateVariant);
    on<ServiceUpdateService>(_onUpdateService);
    on<ServiceUpdateVariant>(_onUpdateVariant);
    on<ServiceDeleteService>(_onDeleteService);
  }

  final ServiceService _serviceService;
  List<ServiceModel> _allServices = [];

  Future<void> _onFetchServices(
    ServiceFetchServices event,
    Emitter<ServiceState> emit,
  ) async {
    if (event.showLoading) {
      emit(const ServiceLoading());
    }

    try {
      final result = await _serviceService.getServices(
        event.token,
        event.outletId,
        searchQuery: event.searchQuery,
      );

      result.fold(
        (error) {
          emit(ServiceFailed(message: error));
        },
        (services) {
          _allServices = services;
          emit(ServiceSuccess(services: services));
        },
      );
    } catch (e) {
      emit(ServiceFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onSearchServices(
    ServiceSearchServices event,
    Emitter<ServiceState> emit,
  ) async {
    if (event.searchQuery.isEmpty) {
      emit(ServiceSuccess(services: _allServices));
      return;
    }

    final filteredServices = _allServices.where((service) {
      final searchLower = event.searchQuery.toLowerCase();
      return service.name.toLowerCase().contains(searchLower) ||
          service.variants.any((variant) =>
              variant.name.toLowerCase().contains(searchLower));
    }).toList();

    emit(ServiceSuccess(services: filteredServices));
  }

  Future<void> _onReset(
    ServiceReset event,
    Emitter<ServiceState> emit,
  ) async {
    _allServices = [];
    emit(const ServiceInitial());
  }

  Future<void> _onCreateService(
    ServiceCreateService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(const ServiceCreateLoading());

    try {
      final result = await _serviceService.createService(
        event.token,
        event.outletId,
        name: event.name,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(ServiceCreateFailed(message: error));
        },
        (service) {
          emit(ServiceCreateSuccess(
            service: service,
            message: 'Layanan berhasil dibuat',
          ));
        },
      );
    } catch (e) {
      emit(ServiceCreateFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onCreateVariant(
    ServiceCreateVariant event,
    Emitter<ServiceState> emit,
  ) async {
    emit(const ServiceCreateLoading());

    try {
      final result = await _serviceService.createServiceVariant(
        event.token,
        event.outletId,
        event.serviceId,
        name: event.name,
        unit: event.unit,
        pricePerUnit: event.pricePerUnit,
        tatDurationHours: event.tatDurationHours,
        note: event.note,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(ServiceCreateFailed(message: error));
        },
        (variant) {
          emit(ServiceCreateSuccess(
            variant: variant,
            message: 'Varian layanan berhasil dibuat',
          ));
        },
      );
    } catch (e) {
      emit(ServiceCreateFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateService(
    ServiceUpdateService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(const ServiceCreateLoading());

    try {
      final result = await _serviceService.updateService(
        event.token,
        event.outletId,
        event.serviceId,
        name: event.name,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(ServiceCreateFailed(message: error));
        },
        (service) {
          emit(ServiceCreateSuccess(
            service: service,
            message: 'Layanan berhasil diupdate',
          ));
        },
      );
    } catch (e) {
      emit(ServiceCreateFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateVariant(
    ServiceUpdateVariant event,
    Emitter<ServiceState> emit,
  ) async {
    emit(const ServiceCreateLoading());

    try {
      final result = await _serviceService.updateServiceVariant(
        event.token,
        event.outletId,
        event.variantId,
        serviceId: event.serviceId,
        name: event.name,
        unit: event.unit,
        pricePerUnit: event.pricePerUnit,
        tatDurationHours: event.tatDurationHours,
        note: event.note,
        isActive: event.isActive,
      );

      result.fold(
        (error) {
          emit(ServiceCreateFailed(message: error));
        },
        (variant) {
          emit(ServiceCreateSuccess(
            variant: variant,
            message: 'Varian layanan berhasil diperbarui',
          ));
        },
      );
    } catch (e) {
      emit(ServiceCreateFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteService(
    ServiceDeleteService event,
    Emitter<ServiceState> emit,
  ) async {
    emit(const ServiceCreateLoading());

    try {
      final result = await _serviceService.deleteService(
        event.token,
        event.outletId,
        event.serviceId,
      );

      result.fold(
        (error) {
          emit(ServiceCreateFailed(message: error));
        },
        (success) {
          emit(const ServiceCreateSuccess(
            message: 'Layanan berhasil dihapus',
          ));

          // Refresh the services list
          add(ServiceFetchServices(
            token: event.token,
            outletId: event.outletId,
            showLoading: false,
          ));
        },
      );
    } catch (e) {
      emit(ServiceCreateFailed(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<void> close() {
    _serviceService.dispose();
    return super.close();
  }
}