import 'package:flutter/material.dart';

class MultiProviders with ChangeNotifier {
  double _slidervalue = 0.0;
  double get slidervalue => _slidervalue;
bool _isOn = false;
  bool get isOn => _isOn;
  void switchValue(bool newValue) {
    _isOn = newValue;
    notifyListeners();
  }


  void sliderValue(double newValue) {
    _slidervalue = newValue;
    notifyListeners();
  }
}
