import 'dart:async';

class RevenueUpdateService {
  static final RevenueUpdateService _instance = RevenueUpdateService._internal();
  factory RevenueUpdateService() => _instance;
  RevenueUpdateService._internal();

  final _revenueUpdateController = StreamController<bool>.broadcast();

  Stream<bool> get revenueUpdateStream => _revenueUpdateController.stream;

  void triggerRevenueUpdate() {
    if (!_revenueUpdateController.isClosed) {
      _revenueUpdateController.add(true);
    }
  }

  void dispose() {
    _revenueUpdateController.close();
  }
}