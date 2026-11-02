import 'package:flutter/material.dart';
import '../../../constants/app_constants.dart';
import '../model/registration_model.dart';
import '../repository/registration_repository.dart';

class RegistrationController extends ChangeNotifier {
  final RegistrationRepository _repository;

  RegistrationController(this._repository) {
    _passwordController.addListener(_updatePasswordStrength);
    _userIdController.addListener(_clearUserIdError);
    _fullNameController.addListener(_clearFullNameError);
    _phoneController.addListener(_clearPhoneError);
  }

  // Text Controllers
  final TextEditingController _userIdController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  TextEditingController get userIdController => _userIdController;
  TextEditingController get fullNameController => _fullNameController;
  TextEditingController get phoneController => _phoneController;
  TextEditingController get passwordController => _passwordController;

  // Password Visibility
  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  // Password Strength & Criteria
  bool _hasMinLength = false;
  bool _hasNumber = false;
  bool _hasSymbol = false;
  int _strengthScore = 0;
  String _strengthLabel = AppConstants.strengthNone;

  bool get hasMinLength => _hasMinLength;
  bool get hasNumber => _hasNumber;
  bool get hasSymbol => _hasSymbol;
  int get strengthScore => _strengthScore;
  String get strengthLabel => _strengthLabel;

  void _updatePasswordStrength() {
    final val = _passwordController.text;
    _hasMinLength = val.length >= 8;
    _hasNumber = RegExp(r'\d').hasMatch(val);
    _hasSymbol = RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(val);

    int score = 0;
    if (val.isNotEmpty) score++;
    if (_hasMinLength) score++;
    if (_hasNumber) score++;
    if (_hasSymbol) score++;

    _strengthScore = score;
    if (score == 0) {
      _strengthLabel = AppConstants.strengthNone;
    } else if (score <= 2) {
      _strengthLabel = AppConstants.strengthWeak;
    } else if (score == 3) {
      _strengthLabel = AppConstants.strengthGood;
    } else {
      _strengthLabel = AppConstants.strengthStrong;
    }

    if (_passwordError != null && _hasMinLength) {
      _passwordError = null;
    }
    notifyListeners();
  }

  // Validation Errors
  String? _userIdError;
  String? _fullNameError;
  String? _phoneError;
  String? _passwordError;

  String? get userIdError => _userIdError;
  String? get fullNameError => _fullNameError;
  String? get phoneError => _phoneError;
  String? get passwordError => _passwordError;

  void _clearUserIdError() {
    if (_userIdError != null) {
      _userIdError = null;
      notifyListeners();
    }
  }

  void _clearFullNameError() {
    if (_fullNameError != null) {
      _fullNameError = null;
      notifyListeners();
    }
  }

  void _clearPhoneError() {
    if (_phoneError != null) {
      _phoneError = null;
      notifyListeners();
    }
  }

  // Alert Banner State
  bool _showBanner = false;
  bool _isBannerSuccess = false;
  String _bannerTitle = '';
  String _bannerDesc = '';

  bool get showBanner => _showBanner;
  bool get isBannerSuccess => _isBannerSuccess;
  String get bannerTitle => _bannerTitle;
  String get bannerDesc => _bannerDesc;

  // Status & Registration
  bool _isLoading = false;
  String? _errorMessage;
  Registration? _registration;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Registration? get registration => _registration;

  bool validate() {
    bool isValid = true;
    final userId = _userIdController.text.trim();
    final fullName = _fullNameController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;

    if (userId.isEmpty) {
      _userIdError = AppConstants.badgeRequired;
      isValid = false;
    } else if (userId.length < 3) {
      _userIdError = AppConstants.badgeInvalidUserId;
      isValid = false;
    } else {
      _userIdError = null;
    }

    if (fullName.isEmpty) {
      _fullNameError = AppConstants.badgeRequired;
      isValid = false;
    } else {
      _fullNameError = null;
    }

    final digitsOnly = phone.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.isEmpty) {
      _phoneError = AppConstants.badgeRequired;
      isValid = false;
    } else if (digitsOnly.length < 7) {
      _phoneError = AppConstants.badgeInvalidPhone;
      isValid = false;
    } else {
      _phoneError = null;
    }

    if (password.isEmpty) {
      _passwordError = AppConstants.badgeRequired;
      isValid = false;
    } else if (password.length < 8) {
      _passwordError = AppConstants.badgePasswordWeak;
      isValid = false;
    } else {
      _passwordError = null;
    }

    notifyListeners();
    return isValid;
  }

  Future<bool> register({String? email}) async {
    if (!validate()) {
      return false;
    }

    _setLoading(true);
    final userId = _userIdController.text.trim();
    final fullName = _fullNameController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;
    final digitsOnly = phone.replaceAll(RegExp(r'\D'), '');
    final resolvedEmail = email ??
        '${digitsOnly.isNotEmpty ? digitsOnly : userId.toLowerCase().replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')}${AppConstants.internalEmailDomain}';

    try {
      _registration = await _repository.register(
        email: resolvedEmail,
        password: password,
        userId: userId,
        fullName: fullName,
        phoneNumber: phone,
      );
      _errorMessage = null;
      _showBanner = true;
      _isBannerSuccess = true;
      _bannerTitle = AppConstants.successAlertTitle;
      _bannerDesc = AppConstants.successAlertSubtitle;
      notifyListeners();
      return true;
    } on RegistrationException catch (e) {
      _errorMessage = e.message;
      _showBanner = true;
      _isBannerSuccess = false;
      _bannerTitle = AppConstants.registrationFailedTitle;
      _bannerDesc = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = AppConstants.defaultErrorMessage;
      _showBanner = true;
      _isBannerSuccess = false;
      _bannerTitle = AppConstants.registrationErrorTitle;
      _bannerDesc = AppConstants.defaultErrorMessage;
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void showLoginRoutingBanner() {
    _showBanner = true;
    _isBannerSuccess = false;
    _bannerTitle = AppConstants.routingAlertTitle;
    _bannerDesc = AppConstants.routingAlertSubtitle;
    notifyListeners();
  }

  void hideBanner() {
    _showBanner = false;
    notifyListeners();
  }

  Future<void> loadProfile() async {
    _setLoading(true);
    try {
      _registration = await _repository.getCurrentProfile();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = AppConstants.loadProfileErrorMessage;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _userIdController.removeListener(_clearUserIdError);
    _fullNameController.removeListener(_clearFullNameError);
    _phoneController.removeListener(_clearPhoneError);
    _passwordController.removeListener(_updatePasswordStrength);
    _userIdController.dispose();
    _fullNameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
