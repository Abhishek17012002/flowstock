class AppConstants {
  AppConstants._();

  // App & Brand Info
  static const String appName = 'FlowStock';
  static const String appVersion = 'v2.4';
  static const String appTagline = 'Every Product. Every Rack. Always Tracked.';

  // Routes
  static const String registrationRoute = '/RegistrationScreen';
  static const String loginRoute = '/LoginScreen';
  static const String homeRoute = '/HomeScreen';
  static const String findItemsRoute = '/FindItemsScreen';
  static const String findingScannerRoute = '/FindingScannerScreen';
  static const String findingCompletedRoute = '/FindingCompletedScreen';
  static const String findingSummaryRoute = '/FindingSummaryScreen';

  // Home Screen
  static const String homeTitle = 'Warehouse Dashboard';
  static const String homeSubtitle = 'FlowStock Operations & Dispatch';
  static const String warehouseWms = 'WAREHOUSE WMS';
  static const String greetingTitle = 'Good Morning,';
  static const String greetingReadyPrompt = "Ready for today's warehouse operations?";
  static const String greetingDefaultName = 'Abhishek';
  static const String defaultOperatorId = 'WH-8492';
  static const String defaultShift = 'Shift A';

  // Home Screen Bento & Stats
  static const String rackStatusOverview = 'Rack Status Overview';
  static const String totalRacksLabel = 'Total Racks';
  static const String totalRacksValue = '240';
  static const String totalRacksCapacity = '100% capacity';
  static const String assignedLabel = 'Assigned';
  static const String assignedValue = '198';
  static const String assignedPercent = '82.5% in use';
  static const String emptyLabel = 'Empty';
  static const String emptyValue = '42';
  static const String emptyStatus = 'Available';

  static const String warehouseStatusHeader = 'WAREHOUSE STATUS';
  static const String dailyActivity = 'Daily Activity';
  static const String currentItemsLabel = 'Current Items';
  static const String currentItemsValue = '14,850';
  static const String currentItemsStatus = 'Total In Stock';
  static const String itemsReceivedLabel = 'Items Received';
  static const String itemsReceivedValue = '1,420';
  static const String itemsReceivedStatus = 'Items Received';
  static const String deliveredLabel = 'Delivered';
  static const String deliveredValue = '865';
  static const String deliveredStatus = 'Dispatched';

  // Home Screen Tasks
  static const String tasksHeader = 'Tasks';
  static const String locateProductsBadge = 'Locate Products';
  static const String findItemsTitle = 'Find Items';
  static const String findItemsDesc = 'Search and locate products across warehouse racks.';

  static const String productAllocationBadge = 'Product Allocation';
  static const String sortingItemsTitle = 'Sorting Items';
  static const String sortingItemsDesc = 'Scan incoming products and allocate them to multiple racks.';

  static const String incomingStockBadge = 'Incoming Stock';
  static const String receiveItemsTitle = 'Receive Items';
  static const String receiveItemsDesc = 'Register products arriving from incoming shipments.';

  static const String orderPackingBadge = 'Order Packing';
  static const String packItemsTitle = 'Pack Items';
  static const String packItemsDesc = 'Manage products and prepare orders for dispatch.';

  static const String outboundOpsBadge = 'Outbound Ops';
  static const String deliveryItemsTitle = 'Delivery Items';
  static const String deliveryItemsDesc = 'Track outgoing shipments and delivery status.';

  static const String auditAndLogsBadge = 'Audit & Logs';
  static const String operationHistoryTitle = 'Operation History';
  static const String operationHistoryDesc = 'View recent scan records, movements, and completed tasks.';

  // Home Screen Quick Access
  static const String quickAccessHeader = 'QUICK ACCESS';
  static const String scanProductTitle = 'Scan Product';
  static const String scanProductDesc = 'Direct Camera / Optic';
  static const String movementLogTitle = 'Movement Log';
  static const String movementLogDesc = 'Audit Trail & Racks';

  static const String logoutButton = 'Log Out';
  static const String logoutDialogTitle = 'Confirm Logout';
  static const String logoutDialogMessage =
      'Are you sure you want to log out of your session?';
  static const String cancel = 'Cancel';
  static const String confirm = 'Log Out';

  // Screen Header
  static const String createAccountTitle = 'Create Your Account';
  static const String createAccountSubtitle =
      'Register to access your warehouse operations.';

  // Form Field Labels & Required Marks
  static const String userIdLabel = 'User ID';
  static const String fullNameLabel = 'Full Name';
  static const String phoneLabel = 'Phone Number';
  static const String passwordLabel = 'Password';
  static const String requiredAsterisk = ' *';

  // Placeholders
  static const String userIdPlaceholder = 'Enter your user ID';
  static const String fullNamePlaceholder = 'Enter your full name';
  static const String phonePlaceholder = '98765 43210';
  static const String passwordPlaceholder = 'Create a password';

  // Hints
  static const String userIdHint =
      'Assigned by Warehouse Ops (e.g., WH-8492)';

  // Country Selector Defaults
  static const String defaultCountryIso = 'IN';
  static const String defaultCountryCode = '+91';
  static const String defaultCountryFlag = '🇮🇳';

  // Password Security Strength
  static const String securityStrengthLabel = 'Security Strength';
  static const String strengthNone = 'None';
  static const String strengthWeak = 'Weak';
  static const String strengthGood = 'Good';
  static const String strengthStrong = 'Strong';

  // Password Criteria
  static const String criteriaMinLength = 'Min 8 chars';
  static const String criteriaNumber = '1 number';
  static const String criteriaSymbol = '1 symbol';

  // Action Buttons
  static const String registerButton = 'Register';
  static const String loginButton = 'Login';
  static const String loginToStationButton = 'Login to Station';

  // Login Screen Content
  static const String omsBadge = 'OMS';
  static const String loginTitle = 'Welcome Back';
  static const String loginSubtitle =
      'Login to continue your warehouse operations and picking queue.';
  static const String loginPhonePlaceholder = 'Enter your registered phone';
  static const String loginPasswordPlaceholder = 'Enter your password';
  static const String rememberDevice = 'Remember Device';
  static const String forgotPassword = 'Forgot Password?';
  static const String noBadgePrompt = "Don't have an operator badge?";
  static const String registerStation = 'Register Station';
  static const String enterpriseSecurityText =
      'Enterprise 256-bit Encrypted Session • ISO 27001';
  static const String authorizing = 'Authorizing...';
  static const String loginFailedTitle = 'Login Failed';
  static const String invalidCredentialsError =
      'Invalid credentials. Please verify your phone and password.';
  static const String forgotPasswordMessage =
      'Please contact your Warehouse Supervisor to reset your station access.';

  // Validation Badges
  static const String badgeInvalidUserId = 'Invalid ID';
  static const String badgeRequired = 'Required';
  static const String badgeInvalidPhone = 'Invalid format';
  static const String badgePasswordWeak = 'Too weak';

  // Security Footer
  static const String securityBadgeText =
      'Secured for Tier-1 Industrial Distribution Nodes';

  // Footer Navigation
  static const String alreadyHaveAccount = 'Already have an account?';

  // Alerts & Errors
  static const String successAlertTitle = 'Account Ready to Dispatch';
  static const String successAlertSubtitle =
      'All warehouse shift criteria satisfied.';
  static const String routingAlertTitle = 'Routing to Warehouse Login';
  static const String routingAlertSubtitle =
      'Authenticating via shift gateway...';
  static const String registrationFailedTitle = 'Registration Failed';
  static const String registrationErrorTitle = 'Registration Error';
  static const String defaultErrorMessage =
      'Something went wrong. Please try again.';
  static const String loadProfileErrorMessage = 'Could not load profile.';
  static const String internalEmailDomain = '@flowstock.com';
  static const String signUpFailedError = 'Sign up failed. Please try again.';
  static const String userIdTakenError = 'This User ID is already taken.';
  static const String phoneRegisteredError =
      'This phone number is already registered.';
  static const String duplicateValueError = 'Duplicate value found.';
  static const String fieldsEmptyError = 'Fields cannot be empty.';
  static const String rlsPolicyError =
      'Permission denied by database security policy. Please ensure "Confirm email" is disabled in Supabase Auth settings.';
}

