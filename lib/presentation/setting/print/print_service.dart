import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/config.dart';
import 'package:flutter_jagoan_laundry_app/data/model/order_response_model.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BluetoothPrinter {
  const BluetoothPrinter({required this.name, required this.address});

  final String name;
  final String address;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BluetoothPrinter &&
        other.name == name &&
        other.address == address;
  }

  @override
  int get hashCode => Object.hash(name, address);
}

class ReceiptItem {
  const ReceiptItem({
    required this.name,
    required this.quantity,
    this.unit,
    required this.price,
    required this.total,
    this.note,
  });

  final String name;
  final double quantity;
  final String? unit;
  final double price;
  final double total;
  final String? note;

  String get quantityLabel {
    final value = quantity % 1 == 0
        ? quantity.toStringAsFixed(0)
        : quantity
              .toStringAsFixed(2)
              .replaceFirst(RegExp(r'0+$'), '')
              .replaceFirst(RegExp(r'\.$'), '');
    final suffix = unit != null && unit!.isNotEmpty ? ' $unit' : '';
    return '$value$suffix';
  }

  factory ReceiptItem.fromOrderItem(OrderItem item) {
    final qty = double.tryParse(item.qty) ?? 0;
    final price = double.tryParse(item.pricePerUnitSnapshot) ?? 0;
    final total = double.tryParse(item.lineTotal) ?? (qty * price);
    return ReceiptItem(
      name: item.name ?? 'Item',
      quantity: qty,
      unit: item.unit,
      price: price,
      total: total,
      note: item.note,
    );
  }
}

class ReceiptData {
  const ReceiptData({
    required this.invoiceNumber,
    required this.createdAt,
    this.finishedAt,
    this.customerName,
    this.customerPhone,
    this.notes,
    this.perfume,
    required this.items,
    required this.subtotal,
    this.discount,
    required this.total,
    this.paymentStatus,
    this.storeName,
    this.cashierName,
  });

  final String invoiceNumber;
  final DateTime createdAt;
  final DateTime? finishedAt;
  final String? customerName;
  final String? customerPhone;
  final String? notes;
  final String? perfume;
  final List<ReceiptItem> items;
  final double subtotal;
  final double? discount;
  final double total;
  final String? paymentStatus;
  final String? storeName;
  final String? cashierName;

  double get discountValue {
    if (discount != null) {
      return discount!.abs();
    }
    final computed = subtotal - total;
    return computed > 0 ? computed : 0;
  }

  ReceiptData copyWith({
    String? customerName,
    String? customerPhone,
    String? notes,
    String? perfume,
    String? storeName,
    String? cashierName,
    DateTime? finishedAt,
    List<ReceiptItem>? items,
    double? subtotal,
    double? discount,
    double? total,
    String? paymentStatus,
  }) {
    return ReceiptData(
      invoiceNumber: invoiceNumber,
      createdAt: createdAt,
      finishedAt: finishedAt ?? this.finishedAt,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      notes: notes ?? this.notes,
      perfume: perfume ?? this.perfume,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      storeName: storeName ?? this.storeName,
      cashierName: cashierName ?? this.cashierName,
    );
  }

  factory ReceiptData.fromOrder(Order order) {
    final createdAt = DateTime.tryParse(order.checkinAt) ?? DateTime.now();
    final estimated = order.etaAt != null
        ? DateTime.tryParse(order.etaAt!)
        : null;
    final items = order.items.map(ReceiptItem.fromOrderItem).toList();
    final subtotal =
        double.tryParse(order.subtotal) ??
        items.fold<double>(0, (sum, item) => sum + item.total);
    final total =
        double.tryParse(order.total) ??
        items.fold<double>(0, (sum, item) => sum + item.total);
    final discountValue = double.tryParse(order.discountValueSnapshot);

    return ReceiptData(
      invoiceNumber: order.invoiceNo,
      createdAt: createdAt,
      finishedAt: estimated,
      customerName: null,
      customerPhone: null,
      notes: order.notes,
      perfume: null,
      items: items,
      subtotal: subtotal,
      discount: discountValue,
      total: total,
      paymentStatus: order.paymentStatus,
      storeName: Config.appName,
      cashierName: null,
    );
  }
}

class PrintServiceException implements Exception {
  PrintServiceException(this.message);
  final String message;

  @override
  String toString() => 'PrintServiceException: $message';
}

class PrintService {
  PrintService._();

  static final PrintService instance = PrintService._();

  static const _printerNameKey = 'selected_printer_name';
  static const _printerAddressKey = 'selected_printer_address';

  final NumberFormat _currencyFormatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );
  final DateFormat _dateFormatter = DateFormat('dd/MM/yyyy HH:mm');

  SharedPreferences? _prefs;
  BluetoothPrinter? _selectedPrinter;

  Future<void> init() async {
    await _ensurePrefs();
    final savedPrinter = await _loadSavedPrinter();
    if (savedPrinter != null) {
      await _autoReconnect(savedPrinter);
    }
  }

  Future<bool> get connectionStatus async {
    return PrintBluetoothThermal.connectionStatus;
  }

  Future<bool> get isBluetoothEnabled async {
    return PrintBluetoothThermal.bluetoothEnabled;
  }

  Future<bool> get hasBluetoothPermission async {
    return PrintBluetoothThermal.isPermissionBluetoothGranted;
  }

  /// Request bluetooth permission from user
  Future<bool> requestBluetoothPermission() async {
    try {
      // For Android API 31+ (Android 12+), need BLUETOOTH_SCAN and BLUETOOTH_CONNECT
      if (await Permission.bluetoothScan.isDenied) {
        final scanStatus = await Permission.bluetoothScan.request();
        if (!scanStatus.isGranted) return false;
      }

      if (await Permission.bluetoothConnect.isDenied) {
        final connectStatus = await Permission.bluetoothConnect.request();
        if (!connectStatus.isGranted) return false;
      }

      // For older Android versions, need BLUETOOTH and BLUETOOTH_ADMIN
      if (await Permission.bluetooth.isDenied) {
        final bluetoothStatus = await Permission.bluetooth.request();
        if (!bluetoothStatus.isGranted) return false;
      }

      // Also need location permission for Bluetooth scanning on some devices
      if (await Permission.location.isDenied) {
        final locationStatus = await Permission.location.request();
        if (!locationStatus.isGranted) return false;
      }

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Error requesting Bluetooth permission: $e');
      }
      return false;
    }
  }

  Future<List<BluetoothPrinter>> scanPrinters() async {
    final printers = await PrintBluetoothThermal.pairedBluetooths;
    return printers
        .map(
          (printer) =>
              BluetoothPrinter(name: printer.name, address: printer.macAdress),
        )
        .toList();
  }

  Future<BluetoothPrinter?> getSavedPrinter() async {
    if (_selectedPrinter != null) {
      return _selectedPrinter;
    }
    return _loadSavedPrinter();
  }

  Future<bool> connectToPrinter(
    BluetoothPrinter printer, {
    bool persistSelection = true,
  }) async {
    try {
      final result = await PrintBluetoothThermal.connect(
        macPrinterAddress: printer.address,
      );
      if (result) {
        _selectedPrinter = printer;
        if (persistSelection) {
          final prefs = await _ensurePrefs();
          await prefs.setString(_printerNameKey, printer.name);
          await prefs.setString(_printerAddressKey, printer.address);
        }
      }
      return result;
    } on PlatformException catch (error) {
      if (kDebugMode) {
        print('Failed to connect printer: $error');
      }
      return false;
    }
  }

  Future<void> forgetPrinter() async {
    final prefs = await _ensurePrefs();
    await prefs.remove(_printerNameKey);
    await prefs.remove(_printerAddressKey);
    _selectedPrinter = null;
  }

  Future<bool> ensureConnected() async {
    if (await PrintBluetoothThermal.connectionStatus) {
      return true;
    }
    final printer = await getSavedPrinter();
    if (printer == null) {
      return false;
    }
    return connectToPrinter(printer, persistSelection: false);
  }

  Future<void> disconnect() async {
    try {
      await PrintBluetoothThermal.disconnect;
    } catch (error) {
      if (kDebugMode) {
        print('Failed to disconnect printer: $error');
      }
    }
  }

  Future<void> printReceipt(ReceiptData data) async {
    final connected = await ensureConnected();
    if (!connected) {
      throw PrintServiceException('Printer belum terhubung.');
    }

    final bytes = await buildReceiptBytes(data);
    final success = await _write(bytes);
    if (!success) {
      throw PrintServiceException('Gagal mengirim data ke printer.');
    }
  }

  Future<List<int>> buildReceiptBytes(ReceiptData data) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);
    List<int> bytes = [];

    bytes += generator.reset();

    final storeName = data.storeName?.isNotEmpty == true
        ? data.storeName!
        : Config.appName;

    bytes += generator.text(
      storeName,
      styles: const PosStyles(
        bold: true,
        align: PosAlign.center,
        height: PosTextSize.size2,
        width: PosTextSize.size2,
      ),
    );

    bytes += generator.text(
      _dateFormatter.format(data.createdAt),
      styles: const PosStyles(align: PosAlign.center),
    );

    bytes += generator.text(
      'Invoice: ${data.invoiceNumber}',
      styles: const PosStyles(align: PosAlign.center),
    );

    if (data.customerName?.isNotEmpty == true ||
        data.customerPhone?.isNotEmpty == true) {
      bytes += generator.hr();
      if (data.customerName?.isNotEmpty == true) {
        bytes += generator.text('Pelanggan : ${data.customerName}');
      }
      if (data.customerPhone?.isNotEmpty == true) {
        bytes += generator.text('Telepon   : ${data.customerPhone}');
      }
    }

    bytes += generator.hr();

    if (data.items.isEmpty) {
      bytes += generator.text('Tidak ada detail layanan');
    } else {
      for (final item in data.items) {
        bytes += generator.text(item.name, styles: const PosStyles(bold: true));

        final qtyLine =
            '${item.quantityLabel} x ${_formatCurrency(item.price)}';

        bytes += generator.row([
          PosColumn(text: qtyLine, width: 6),
          PosColumn(
            text: _formatCurrency(item.total),
            width: 6,
            styles: const PosStyles(align: PosAlign.right),
          ),
        ]);

        if (item.note?.isNotEmpty == true) {
          bytes += generator.text('Catatan: ${item.note}');
        }

        bytes += generator.emptyLines(1);
      }
    }

    bytes += generator.hr();

    bytes += generator.row([
      PosColumn(text: 'Subtotal', width: 6),
      PosColumn(
        text: _formatCurrency(data.subtotal),
        width: 6,
        styles: const PosStyles(align: PosAlign.right),
      ),
    ]);

    final discountValue = data.discountValue;
    if (discountValue > 0) {
      bytes += generator.row([
        PosColumn(text: 'Diskon', width: 6),
        PosColumn(
          text: '-${_formatCurrency(discountValue)}',
          width: 6,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]);
    }

    bytes += generator.row([
      PosColumn(text: 'Total', width: 6, styles: PosStyles(bold: true)),
      PosColumn(
        text: _formatCurrency(data.total),
        width: 6,
        styles: const PosStyles(align: PosAlign.right, bold: true),
      ),
    ]);

    if (data.paymentStatus?.isNotEmpty == true) {
      bytes += generator.text('Status Pembayaran: ${data.paymentStatus}');
    }

    if (data.perfume?.isNotEmpty == true) {
      bytes += generator.text('Parfum: ${data.perfume}');
    }

    if (data.notes?.isNotEmpty == true) {
      bytes += generator.text('Catatan: ${data.notes}');
    }

    if (data.finishedAt != null) {
      bytes += generator.text(
        'Estimasi Selesai: ${_dateFormatter.format(data.finishedAt!)}',
      );
    }

    if (data.cashierName?.isNotEmpty == true) {
      bytes += generator.text('Kasir: ${data.cashierName}');
    }

    bytes += generator.emptyLines(1);
    bytes += generator.text(
      'Terima kasih telah mempercayakan cucian Anda!',
      styles: const PosStyles(align: PosAlign.center),
    );
    bytes += generator.emptyLines(1);
    bytes += generator.qrcode(data.invoiceNumber, size: QRSize.size6);
    bytes += generator.feed(3);

    return bytes;
  }

  Future<SharedPreferences> _ensurePrefs() async {
    if (_prefs != null) {
      return _prefs!;
    }
    _prefs = await SharedPreferences.getInstance();
    return _prefs!;
  }

  Future<BluetoothPrinter?> _loadSavedPrinter() async {
    final prefs = await _ensurePrefs();
    final name = prefs.getString(_printerNameKey);
    final address = prefs.getString(_printerAddressKey);
    if (name != null && address != null) {
      _selectedPrinter = BluetoothPrinter(name: name, address: address);
    } else {
      _selectedPrinter = null;
    }
    return _selectedPrinter;
  }

  Future<void> _autoReconnect(BluetoothPrinter printer) async {
    try {
      if (await PrintBluetoothThermal.connectionStatus) {
        return;
      }
      await PrintBluetoothThermal.connect(macPrinterAddress: printer.address);
    } catch (error) {
      if (kDebugMode) {
        print('Auto reconnect failed: $error');
      }
    }
  }

  Future<bool> _write(List<int> bytes) async {
    try {
      return await PrintBluetoothThermal.writeBytes(bytes);
    } on PlatformException catch (error) {
      if (kDebugMode) {
        print('Failed to write bytes: $error');
      }
      return false;
    }
  }

  String _formatCurrency(double value) {
    return _currencyFormatter.format(value);
  }
}
