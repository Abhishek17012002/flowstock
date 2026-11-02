import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../constants/app_constants.dart';
import '../repository/auth_repository.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _repository;

  AuthController(this._repository) {
    _phoneController.addListener(_clearPhoneError);
    _passwordController.addListener(_clearPasswordError);
  }

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  TextEditingController get phoneController => _phoneController;
  TextEditingController get passwordController => _passwordController;

  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  bool _rememberDevice = true;
  bool get rememberDevice => _rememberDevice;

  void toggleRememberDevice() {
    _rememberDevice = !_rememberDevice;
    notifyListeners();
  }

  void setRememberDevice(bool value) {
    _rememberDevice = value;
    notifyListeners();
  }

  String? _phoneError;
  String? _passwordError;
  String? get phoneError => _phoneError;
  String? get passwordError => _passwordError;

  void _clearPhoneError() {
    if (_phoneError != null) {
      _phoneError = null;
      notifyListeners();
    }
  }

  void _clearPasswordError() {
    if (_passwordError != null) {
      _passwordError = null;
      notifyListeners();
    }
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _showBanner = false;
  String _bannerTitle = '';
  String _bannerDesc = '';
  bool get showBanner => _showBanner;
  String get bannerTitle => _bannerTitle;
  String get bannerDesc => _bannerDesc;

  void hideBanner() {
    _showBanner = false;
    notifyListeners();
  }

  bool validate() {
    bool isValid = true;
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;

    if (phone.isEmpty) {
      _phoneError = AppConstants.badgeRequired;
      isValid = false;
    } else {
      _phoneError = null;
    }

    if (password.isEmpty) {
      _passwordError = AppConstants.badgeRequired;
      isValid = false;
    } else {
      _passwordError = null;
    }

    notifyListeners();
    return isValid;
  }

  Future<bool> login() async {
    if (!validate()) return false;

    _isLoading = true;
    _showBanner = false;
    notifyListeners();

    try {
      await _repository.login(
        phone: _phoneController.text.trim(),
        password: _passwordController.text,
      );
      return true;
    } on AuthException catch (e) {
      _showBanner = true;
      _bannerTitle = AppConstants.loginFailedTitle;
      _bannerDesc = e.message;
      return false;
    } catch (_) {
      _showBanner = true;
      _bannerTitle = AppConstants.loginFailedTitle;
      _bannerDesc = AppConstants.invalidCredentialsError;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _phoneController.removeListener(_clearPhoneError);
    _passwordController.removeListener(_clearPasswordError);
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

