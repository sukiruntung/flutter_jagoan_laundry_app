import '../../../data/model/service_model.dart';

abstract class ServiceState {
  const ServiceState();
}

class ServiceInitial extends ServiceState {
  const ServiceInitial();
}

class ServiceLoading extends ServiceState {
  const ServiceLoading();
}

class ServiceSuccess extends ServiceState {
  final List<ServiceModel> services;
  final String? message;

  const ServiceSuccess({
    required this.services,
    this.message,
  });
}

class ServiceFailed extends ServiceState {
  final String message;

  const ServiceFailed({
    required this.message,
  });
}

class ServiceCreateLoading extends ServiceState {
  const ServiceCreateLoading();
}

class ServiceCreateSuccess extends ServiceState {
  final ServiceModel? service;
  final Map<String, dynamic>? variant;
  final String message;

  const ServiceCreateSuccess({
    this.service,
    this.variant,
    required this.message,
  });
}

class ServiceCreateFailed extends ServiceState {
  final String message;

  const ServiceCreateFailed({
    required this.message,
  });
}