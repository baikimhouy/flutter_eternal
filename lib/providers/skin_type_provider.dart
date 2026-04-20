import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class SkinTypeProvider extends ChangeNotifier {
  String _skinType = 'normal';
  String get skinType => _skinType;

  SkinTypeProvider() { _load(); }

  Future<void> _load() async {
    _skinType = await StorageService.getSkinType();
    notifyListeners();
  }

  Future<void> set(String type) async {
    _skinType = type;
    await StorageService.saveSkinType(type);
    notifyListeners();
  }
}
