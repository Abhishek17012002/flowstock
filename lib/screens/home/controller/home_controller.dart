import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../constants/api_constants.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_constants.dart';
import '../model/home_task_model.dart';

class HomeController extends ChangeNotifier {
  final SupabaseClient _supabase;
  StreamSubscription<AuthState>? _authSubscription;
  bool _isLoading = false;
  int _selectedNavIndex = 0;

  String _operatorName = AppConstants.greetingDefaultName;
  String _operatorId = AppConstants.defaultOperatorId;
  String _shift = AppConstants.defaultShift;

  HomeController(this._supabase) {
    _loadOperatorProfile();
    _authSubscription = _supabase.auth.onAuthStateChange.listen((data) {
      final event = data.event;
      if (event == AuthChangeEvent.signedIn ||
          event == AuthChangeEvent.tokenRefreshed ||
          event == AuthChangeEvent.userUpdated) {
        _loadOperatorProfile();
      }
    });
  }

  bool get isLoading => _isLoading;
  int get selectedNavIndex => _selectedNavIndex;
  String get operatorName => _operatorName;
  String get operatorId => _operatorId;
  String get shift => _shift;
  User? get currentUser => _supabase.auth.currentUser;

  // Rack and Warehouse Stats
  final int totalRacks = 240;
  final int assignedRacks = 198;
  final int emptyRacks = 42;
  final double assignedRatio = 0.825;
  final double emptyRatio = 0.175;

  final String currentItems = AppConstants.currentItemsValue;
  final String itemsReceived = AppConstants.itemsReceivedValue;
  final String itemsDelivered = AppConstants.deliveredValue;

  // Task Items matching Stitch specifications
  List<HomeTaskItem> get tasks => const [
        HomeTaskItem(
          id: 'find_items',
          title: AppConstants.findItemsTitle,
          badge: AppConstants.locateProductsBadge,
          description: AppConstants.findItemsDesc,
          icon: Icons.search_rounded,
          iconColor: AppColors.stitchPrimaryContainer,
          iconBackgroundColor: AppColors.stitchSurfaceContainer,
          badgeBackgroundColor: AppColors.stitchSurfaceContainer,
          badgeTextColor: AppColors.stitchOnSecondaryContainer,
        ),
        HomeTaskItem(
          id: 'sorting_items',
          title: AppConstants.sortingItemsTitle,
          badge: AppConstants.productAllocationBadge,
          description: AppConstants.sortingItemsDesc,
          icon: Icons.sort_rounded,
          iconColor: AppColors.stitchPrimaryContainer,
          iconBackgroundColor: AppColors.stitchSurfaceContainer,
          badgeBackgroundColor: AppColors.stitchSurfaceContainer,
          badgeTextColor: AppColors.stitchOnSecondaryContainer,
        ),
        HomeTaskItem(
          id: 'receive_items',
          title: AppConstants.receiveItemsTitle,
          badge: AppConstants.incomingStockBadge,
          description: AppConstants.receiveItemsDesc,
          icon: Icons.move_to_inbox_rounded,
          iconColor: AppColors.stitchTertiary,
          iconBackgroundColor: AppColors.stitchTertiaryFixed,
          badgeBackgroundColor: AppColors.stitchTertiaryFixed,
          badgeTextColor: AppColors.stitchTertiary,
        ),
        HomeTaskItem(
          id: 'pack_items',
          title: AppConstants.packItemsTitle,
          badge: AppConstants.orderPackingBadge,
          description: AppConstants.packItemsDesc,
          icon: Icons.inventory_2_outlined,
          iconColor: AppColors.stitchInverseSurface,
          iconBackgroundColor: AppColors.stitchSurfaceContainerHigh,
          badgeBackgroundColor: AppColors.stitchSurfaceContainerHigh,
          badgeTextColor: AppColors.stitchOnSurface,
        ),
        HomeTaskItem(
          id: 'delivery_items',
          title: AppConstants.deliveryItemsTitle,
          badge: AppConstants.outboundOpsBadge,
          description: AppConstants.deliveryItemsDesc,
          icon: Icons.local_shipping_outlined,
          iconColor: AppColors.stitchTertiary,
          iconBackgroundColor: AppColors.stitchTertiaryFixed,
          badgeBackgroundColor: AppColors.stitchTertiaryFixed,
          badgeTextColor: AppColors.stitchTertiary,
        ),
        HomeTaskItem(
          id: 'operation_history',
          title: AppConstants.operationHistoryTitle,
          badge: AppConstants.auditAndLogsBadge,
          description: AppConstants.operationHistoryDesc,
          icon: Icons.history_rounded,
          iconColor: AppColors.stitchInverseSurface,
          iconBackgroundColor: AppColors.stitchSurfaceContainerHigh,
          badgeBackgroundColor: AppColors.stitchSurfaceContainer,
          badgeTextColor: AppColors.stitchOnSecondaryContainer,
        ),
      ];

  // Quick Access items matching Stitch
  List<HomeQuickAccessItem> get quickAccessItems => const [
        HomeQuickAccessItem(
          id: 'scan_product',
          title: AppConstants.scanProductTitle,
          subtitle: AppConstants.scanProductDesc,
          icon: Icons.qr_code_scanner_rounded,
          iconColor: AppColors.stitchPrimaryContainer,
          iconBackgroundColor: AppColors.stitchSurfaceContainer,
        ),
        HomeQuickAccessItem(
          id: 'movement_log',
          title: AppConstants.movementLogTitle,
          subtitle: AppConstants.movementLogDesc,
          icon: Icons.schedule_rounded,
          iconColor: AppColors.stitchSecondary,
          iconBackgroundColor: AppColors.stitchSurfaceContainerHigh,
        ),
      ];

  void setNavIndex(int index) {
    if (_selectedNavIndex != index) {
      _selectedNavIndex = index;
      notifyListeners();
    }
  }

  Future<void> _loadOperatorProfile() async {
    final user = currentUser;
    if (user == null) return;

    // Check user_metadata first
    final meta = user.userMetadata;
    if (meta != null) {
      if (meta['full name'] != null && (meta['full name'] as String).isNotEmpty) {
        _operatorName = meta['full name'] as String;
      }
      if (meta['user id'] != null && (meta['user id'] as String).isNotEmpty) {
        _operatorId = meta['user id'] as String;
      }
    }

    try {
      final res = await _supabase
          .from(ApiConstants.registrationTable)
          .select()
          .eq('id', user.id)
          .maybeSingle();

      if (res != null) {
        if (res['full name'] != null && (res['full name'] as String).isNotEmpty) {
          _operatorName = res['full name'] as String;
        }
        if (res['user id'] != null && (res['user id'] as String).isNotEmpty) {
          _operatorId = res['user id'] as String;
        }
      }
    } catch (_) {
      // Retain fallback defaults
    }
    notifyListeners();
  }

  Future<bool> logout() async {
    _isLoading = true;
    notifyListeners();
    try {
      await _supabase.auth.signOut();
      return true;
    } catch (_) {
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
