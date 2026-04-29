import 'package:flutter/material.dart';

class AppRouteObserver extends NavigatorObserver {
  static final AppRouteObserver instance = AppRouteObserver._();
  AppRouteObserver._();

  final List<VoidCallback> _listeners = [];

  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  void _notifyListeners() {
    for (final l in _listeners) {
      l();
    }
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    _notifyListeners();
  }
}