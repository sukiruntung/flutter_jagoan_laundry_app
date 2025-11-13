abstract class ServiceEvent {
  const ServiceEvent();
}

class ServiceFetchServices extends ServiceEvent {
  final String token;
  final int outletId;
  final String? searchQuery;
  final bool showLoading;

  const ServiceFetchServices({
    required this.token,
    required this.outletId,
    this.searchQuery,
    this.showLoading = true,
  });
}

class ServiceSearchServices extends ServiceEvent {
  final String searchQuery;

  const ServiceSearchServices({
    required this.searchQuery,
  });
}

class ServiceReset extends ServiceEvent {
  const ServiceReset();
}

class ServiceCreateService extends ServiceEvent {
  final String token;
  final int outletId;
  final String name;
  final bool isActive;

  const ServiceCreateService({
    required this.token,
    required this.outletId,
    required this.name,
    required this.isActive,
  });
}

class ServiceCreateVariant extends ServiceEvent {
  final String token;
  final int outletId;
  final int serviceId;
  final String name;
  final String unit;
  final double pricePerUnit;
  final int tatDurationHours;
  final String note;
  final bool isActive;

  const ServiceCreateVariant({
    required this.token,
    required this.outletId,
    required this.serviceId,
    required this.name,
    required this.unit,
    required this.pricePerUnit,
    required this.tatDurationHours,
    this.note = '-',
    this.isActive = true,
  });
}

class ServiceUpdateService extends ServiceEvent {
  final String token;
  final int outletId;
  final int serviceId;
  final String name;
  final bool isActive;

  const ServiceUpdateService({
    required this.token,
    required this.outletId,
    required this.serviceId,
    required this.name,
    required this.isActive,
  });
}

class ServiceUpdateVariant extends ServiceEvent {
  final String token;
  final int outletId;
  final int variantId;
  final int serviceId;
  final String name;
  final String unit;
  final double pricePerUnit;
  final int tatDurationHours;
  final String note;
  final bool isActive;

  const ServiceUpdateVariant({
    required this.token,
    required this.outletId,
    required this.variantId,
    required this.serviceId,
    required this.name,
    required this.unit,
    required this.pricePerUnit,
    required this.tatDurationHours,
    this.note = '-',
    this.isActive = true,
  });
}

class ServiceDeleteService extends ServiceEvent {
  final String token;
  final int outletId;
  final int serviceId;

  const ServiceDeleteService({
    required this.token,
    required this.outletId,
    required this.serviceId,
  });
}