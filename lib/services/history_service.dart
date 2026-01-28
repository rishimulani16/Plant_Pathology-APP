import 'package:plant_disease_detector/models/scan_result.dart';

class HistoryService {
  static final HistoryService _instance = HistoryService._internal();
  factory HistoryService() => _instance;
  HistoryService._internal();

  final List<ScanResult> _history = [];

  List<ScanResult> get history => List.unmodifiable(_history);

  void addResult(ScanResult result) {
    _history.insert(0, result); // Add to beginning
  }

  void removeResult(String id) {
    _history.removeWhere((result) => result.id == id);
  }

  void clearHistory() {
    _history.clear();
  }
}
