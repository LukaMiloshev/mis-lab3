import 'package:flutter/foundation.dart';
import '../models/meal.dart';

class FavoritesService extends ChangeNotifier {
  static final FavoritesService instance = FavoritesService._();
  FavoritesService._();

  final List<Meal> _favorites = [];
  List<Meal> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(Meal meal) => _favorites.any((m) => m.id == meal.id);

  void toggle(Meal meal) {
    if (isFavorite(meal)) {
      _favorites.removeWhere((m) => m.id == meal.id);
    } else {
      _favorites.add(meal);
    }
    notifyListeners();
  }
}