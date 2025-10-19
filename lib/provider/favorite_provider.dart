import 'package:flutter/widgets.dart';

class FavoriteProvider with ChangeNotifier {
 final List<int> _favoriteItems = [];

  List<int> get favoriteItems => _favoriteItems;

  void toggleFavoriteItem(int index) {
    if (_favoriteItems.contains(index)) {
      _favoriteItems.remove(index);
      notifyListeners();
    } else {
      _favoriteItems.add(index);
      notifyListeners();
    }
  }
}
