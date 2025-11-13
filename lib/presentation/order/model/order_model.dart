enum OrderStatus { antrian, proses, siap, selesai, batal }

enum Gender { male, female }

class OrderModel {
  final String name;
  final Gender gender;
  final DateTime checkIn;
  final DateTime estDone;
  final int services;
  final num total;
  final OrderStatus status;

  OrderModel({
    required this.name,
    required this.gender,
    required this.checkIn,
    required this.estDone,
    required this.services,
    required this.total,
    required this.status,
  });

  static String getStatusLabel(OrderStatus status) {
    switch (status) {
      case OrderStatus.antrian:
        return 'Antrian';
      case OrderStatus.proses:
        return 'Proses';
      case OrderStatus.siap:
        return 'Siap';
      case OrderStatus.selesai:
        return 'Selesai';
      case OrderStatus.batal:
        return 'Batal';
    }
  }
}
