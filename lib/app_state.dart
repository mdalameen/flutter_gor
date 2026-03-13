class AppState {
  AppState._();

  bool get isLoggedIn => _isLoggedIn;

  bool _isLoggedIn = false;

  void setLoggedIn(bool value) {
    _isLoggedIn = value;
  }

  static final AppState instance = AppState._();
}
