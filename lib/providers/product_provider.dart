import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductProvider extends ChangeNotifier {
  final List<ProductModel> _favorites = [];
  List<ProductModel> get favorites => _favorites;

  void toggleFavorite(ProductModel p) {
    if (_favorites.contains(p)) {
      _favorites.remove(p);
    } else {
      _favorites.add(p);
    }
    notifyListeners();
  }

  bool isFavorite(ProductModel p) => _favorites.contains(p);
}
