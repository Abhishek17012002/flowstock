import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/finding_item_model.dart';
import '../model/finding_session_model.dart';
import '../repository/finding_repository.dart';
import '../utils/audio_haptic_helper.dart';

class FindingController extends ChangeNotifier {
  final FindingRepository _repository;
  final SupabaseClient _supabase;

  FindingController(this._repository, this._supabase) {
    _taskNameController.text = 'Task #FT-8492-ZoneB';
    _bulkTextController.addListener(_onBulkInputChanged);
  }

  // -------------------------------------------------------------
  // Section 1: Task Creation State
  // -------------------------------------------------------------
  final TextEditingController _taskNameController = TextEditingController();
  final TextEditingController _manualBarcodeController = TextEditingController();
  final TextEditingController _bulkTextController = TextEditingController();

  TextEditingController get taskNameController => _taskNameController;
  TextEditingController get manualBarcodeController => _manualBarcodeController;
  TextEditingController get bulkTextController => _bulkTextController;

  bool _isBulkTab = false;
  bool get isBulkTab => _isBulkTab;

  final List<String> _queuedBarcodes = [];
  final Set<String> _deletedBarcodes = {};
  List<String> get queuedBarcodes => List.unmodifiable(_queuedBarcodes);

  int _detectedBulkCount = 0;
  int _duplicateBulkCount = 0;
  int get detectedBulkCount => _detectedBulkCount;
  int get duplicateBulkCount => _duplicateBulkCount;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isSyncing = false;
  bool get isSyncing => _isSyncing;

  bool _isDeleting = false;
  bool get isDeleting => _isDeleting;

  String? _deletingBarcode;
  String? get deletingBarcode => _deletingBarcode;

  String? _taskCreateError;
  String? get taskCreateError => _taskCreateError;

  String get currentUserId => _supabase.auth.currentUser?.id ?? 'WH-8492';

  /// Synchronizes state without auto-loading master data into the locator queue.
  Future<void> syncWithSupabase() async {
    _isSyncing = true;
    notifyListeners();
    // Intentionally do not auto-populate _queuedBarcodes with master data.
    // The locator queue starts clean and displays only items the user explicitly adds.
    _isSyncing = false;
    notifyListeners();
  }

  void setTab(bool isBulk) {
    if (_isBulkTab != isBulk) {
      _isBulkTab = isBulk;
      notifyListeners();
    }
  }

  void _onBulkInputChanged() {
    final text = _bulkTextController.text;
    final lines = text
        .split('\n')
        .map((l) => l.trim().toUpperCase())
        .where((l) => l.isNotEmpty)
        .toList();

    final unique = lines.toSet().toList();
    _detectedBulkCount = unique.length;
    _duplicateBulkCount = lines.length - unique.length;
    notifyListeners();
  }

  /// Adds a single barcode entered manually. Prevents duplicates within the session.
  /// If an active session exists in Supabase, immediately inserts it.
  Future<bool> addManualBarcode() async {
    final barcode = _manualBarcodeController.text.trim().toUpperCase();
    if (barcode.isEmpty) return false;

    if (_queuedBarcodes.contains(barcode)) {
      _taskCreateError = 'Barcode "$barcode" is already in queue';
      notifyListeners();
      return false;
    }

    _deletedBarcodes.remove(barcode);
    _queuedBarcodes.insert(0, barcode);
    _manualBarcodeController.clear();
    _taskCreateError = null;
    notifyListeners();

    if (_currentSession != null) {
      try {
        final added = await _repository.addItemsToSession(
          sessionId: _currentSession!.id,
          barcodes: [barcode],
        );
        _sessionItems.addAll(added);
        notifyListeners();
      } catch (e) {
        _taskCreateError = 'Added locally, but failed to sync to Supabase: $e';
        notifyListeners();
      }
    }

    return true;
  }

  /// Adds barcodes from the bulk textarea. Prevents duplicates within the session.
  /// If an active session exists in Supabase, immediately inserts them.
  Future<int> addBulkBarcodes() async {
    final text = _bulkTextController.text;
    final lines = text
        .split('\n')
        .map((l) => l.trim().toUpperCase())
        .where((l) => l.isNotEmpty)
        .toList();

    if (lines.isEmpty) return 0;

    final newBarcodes = <String>[];
    for (final barcode in lines) {
      if (!_queuedBarcodes.contains(barcode)) {
        _deletedBarcodes.remove(barcode);
        _queuedBarcodes.add(barcode);
        newBarcodes.add(barcode);
      }
    }

    _bulkTextController.clear();
    _detectedBulkCount = 0;
    _duplicateBulkCount = 0;
    _isBulkTab = false;
    _taskCreateError = null;
    notifyListeners();

    if (_currentSession != null && newBarcodes.isNotEmpty) {
      try {
        final added = await _repository.addItemsToSession(
          sessionId: _currentSession!.id,
          barcodes: newBarcodes,
        );
        _sessionItems.addAll(added);
        notifyListeners();
      } catch (e) {
        _taskCreateError = 'Added locally, but failed to sync to Supabase: $e';
        notifyListeners();
      }
    }

    return newBarcodes.length;
  }

  /// Removes a single barcode from the queue and deletes it from Supabase.
  Future<void> removeQueuedBarcode(String barcode) async {
    final cleanBarcode = barcode.trim().toUpperCase();
    _deletedBarcodes.add(cleanBarcode);
    _deletingBarcode = cleanBarcode;
    _taskCreateError = null;

    // Remove locally from queued barcodes and session items
    _queuedBarcodes.remove(cleanBarcode);
    _sessionItems.removeWhere((i) => i.productBarcode.toUpperCase() == cleanBarcode);
    notifyListeners();

    // Delete from Supabase
    try {
      final sessionId = _currentSession?.id;
      if (sessionId != null) {
        await _repository.deleteSessionItem(
          sessionId: sessionId,
          barcode: cleanBarcode,
        );
      }
    } catch (_) {
      // Local removal is guaranteed
    } finally {
      _deletingBarcode = null;
      notifyListeners();
    }
  }

  /// Clears all queued barcodes and deletes them/their session from Supabase.
  Future<void> clearQueue() async {
    _isDeleting = true;
    _taskCreateError = null;
    _deletedBarcodes.addAll(_queuedBarcodes);
    _queuedBarcodes.clear();
    _sessionItems.clear();
    notifyListeners();

    try {
      final sessionId = _currentSession?.id;
      if (sessionId != null) {
        await _repository.clearAllSessionItems(sessionId);
        await _repository.deleteSession(sessionId);
        _currentSession = null;
      }
    } catch (_) {
    } finally {
      _isDeleting = false;
      notifyListeners();
    }
  }

  // -------------------------------------------------------------
  // Section 2: Session & Scanning State
  // -------------------------------------------------------------
  FindingSession? _currentSession;
  FindingSession? get currentSession => _currentSession;

  List<FindingItem> _sessionItems = [];
  List<FindingItem> get sessionItems => List.unmodifiable(_sessionItems);

  MobileScannerController? _cameraController;
  MobileScannerController? get cameraController => _cameraController;

  bool _cameraPermissionGranted = true;
  bool get cameraPermissionGranted => _cameraPermissionGranted;

  String? _lastScannedBarcode;
  DateTime? _lastScannedTime;

  bool _soundEnabled = true;
  bool get soundEnabled => _soundEnabled;

  bool _torchEnabled = false;
  bool get torchEnabled => _torchEnabled;

  bool _isScanningPaused = false;
  bool get isScanningPaused => _isScanningPaused;

  FindingItem? _matchedItem;
  FindingItem? get matchedItem => _matchedItem;

  String? _unmatchedBarcode;
  String? get unmatchedBarcode => _unmatchedBarcode;
  Timer? _unmatchedTimer;

  bool _isCommitting = false;
  bool get isCommitting => _isCommitting;

  String? _commitError;
  String? get commitError => _commitError;

  String? _hudIgnoredBarcode;
  String? get hudIgnoredBarcode => _hudIgnoredBarcode;
  Timer? _hudTimer;

  // Session Statistics
  int get totalCount => _sessionItems.length;
  int get foundCount => _sessionItems.where((i) => i.isFound).length;
  int get remainingCount => totalCount - foundCount;
  double get progressRatio => totalCount == 0 ? 0.0 : foundCount / totalCount;
  int get progressPercent => (progressRatio * 100).round();

  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    notifyListeners();
  }

  Future<void> toggleTorch() async {
    _torchEnabled = !_torchEnabled;
    if (_cameraController != null) {
      await _cameraController!.toggleTorch();
    }
    notifyListeners();
  }

  /// Initializes or re-initializes the mobile_scanner controller with full format support
  Future<void> initScanner() async {
    // 1. Request camera permission upfront via permission_handler
    try {
      final status = await Permission.camera.request();
      _cameraPermissionGranted = status.isGranted || status.isLimited;
    } catch (_) {
      _cameraPermissionGranted = true;
    }

    if (!_cameraPermissionGranted) {
      notifyListeners();
      return;
    }

    // 2. Safely dispose any previous controller instance to avoid CameraX lockups
    try {
      await _cameraController?.dispose();
    } catch (_) {}

    // 3. Create fresh MobileScannerController with all formats enabled and normal speed
    _cameraController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      detectionTimeoutMs: 400,
      facing: CameraFacing.back,
      torchEnabled: _torchEnabled,
      formats: const [BarcodeFormat.all],
    );

    // 4. Reset scanning state flags
    _isScanningPaused = false;
    _matchedItem = null;
    _unmatchedBarcode = null;
    _commitError = null;
    _lastScannedBarcode = null;
    _lastScannedTime = null;

    notifyListeners();
  }

  /// Creates a session in Supabase and navigates to scanning
  Future<bool> startFindingSession() async {
    final taskName = _taskNameController.text.trim();
    if (taskName.isEmpty) {
      _taskCreateError = 'Please enter a task name';
      notifyListeners();
      return false;
    }

    if (_queuedBarcodes.isEmpty) {
      _taskCreateError = 'Please add at least one product barcode';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _taskCreateError = null;
    notifyListeners();

    try {
      // If a non-completed session with the exact same task name already exists, reuse it
      if (_currentSession != null &&
          !_currentSession!.isCompleted &&
          _currentSession!.taskName.trim().toUpperCase() == taskName.toUpperCase()) {
        final existingBarcodes = _sessionItems
            .map((i) => i.productBarcode.replaceAll(RegExp(r'[\r\n\t]'), '').trim().toUpperCase())
            .toSet();
        final missing = _queuedBarcodes
            .where((b) => !existingBarcodes.contains(b.replaceAll(RegExp(r'[\r\n\t]'), '').trim().toUpperCase()))
            .toList();
        if (missing.isNotEmpty) {
          final added = await _repository.addItemsToSession(
            sessionId: _currentSession!.id,
            barcodes: missing,
          );
          _sessionItems.addAll(added);
        }
        await initScanner();
        return true;
      }

      // Otherwise create a new session
      final result = await _repository.createSessionWithItems(
        taskName: taskName,
        barcodes: _queuedBarcodes,
        createdBy: currentUserId,
      );

      _currentSession = result.session;
      _sessionItems = result.items;
      await initScanner();
      return true;
    } catch (e) {
      _taskCreateError = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Triggered whenever MobileScanner detects a QR / barcode
  void onBarcodeDetected(BarcodeCapture capture) {
    if (_isScanningPaused || _matchedItem != null || _isCommitting) {
      return;
    }

    for (final barcode in capture.barcodes) {
      final raw = (barcode.rawValue ?? barcode.displayValue)
          ?.replaceAll(RegExp(r'[\r\n\t]'), '')
          .trim()
          .toUpperCase();
      if (raw == null || raw.isEmpty) continue;

      debugPrint('Flowstock scanner detected barcode: "$raw"');

      // 1. Look for a pending match in this session
      FindingItem? match;
      for (final item in _sessionItems) {
        final target = item.productBarcode
            .replaceAll(RegExp(r'[\r\n\t]'), '')
            .trim()
            .toUpperCase();
        if (!item.isFound && target == raw) {
          match = item;
          break;
        }
      }

      if (match != null) {
        // MATCH FOUND:
        debugPrint('Flowstock scanner MATCH FOUND: "$raw" (item ${match.id})');

        // 1. Pause scanning in memory (prevents processing further frames while modal is open)
        _isScanningPaused = true;

        // 2. Clear any unmatched popup
        _unmatchedBarcode = null;
        _unmatchedTimer?.cancel();
        _lastScannedBarcode = null;
        _lastScannedTime = null;

        // 3. Play success sound & trigger vibration
        AudioHapticHelper.triggerItemFoundFeedback(playAudio: _soundEnabled);

        // 4. Set matched item & display green Item Found popup
        _matchedItem = match;
        _commitError = null;
        notifyListeners();
        return;
      } else {
        // ITEM NOT MATCHED:
        debugPrint('Flowstock scanner ITEM NOT MATCHED: "$raw"');

        // Throttle feedback for the exact same barcode to once every 1.5 seconds
        final now = DateTime.now();
        if (_lastScannedBarcode == raw &&
            _lastScannedTime != null &&
            now.difference(_lastScannedTime!).inMilliseconds < 1500) {
          return;
        }
        _lastScannedBarcode = raw;
        _lastScannedTime = now;

        // 1. Play alert sound & warning vibration
        AudioHapticHelper.triggerUnmatchedFeedback(playAudio: _soundEnabled);

        // 2. Set unmatched barcode to trigger RED color popup
        _unmatchedBarcode = raw;
        _unmatchedTimer?.cancel();
        _unmatchedTimer = Timer(const Duration(milliseconds: 2800), () {
          _unmatchedBarcode = null;
          notifyListeners();
        });
        notifyListeners();
        return;
      }
    }
  }

  /// Operator dismisses the unmatched item popup
  void dismissUnmatchedModal() {
    _unmatchedBarcode = null;
    _unmatchedTimer?.cancel();
    notifyListeners();
  }

  /// Dynamically appends the scanned unmatched barcode to active session in Supabase
  Future<void> addUnmatchedItemToActiveSession() async {
    final barcode = _unmatchedBarcode;
    if (barcode == null || _currentSession == null) return;

    try {
      final added = await _repository.addItemsToSession(
        sessionId: _currentSession!.id,
        barcodes: [barcode],
      );
      _sessionItems.addAll(added);
      if (!_queuedBarcodes.contains(barcode)) {
        _queuedBarcodes.add(barcode);
      }
      dismissUnmatchedModal();
    } catch (e) {
      _commitError = 'Failed to add item to Supabase: $e';
      notifyListeners();
    }
  }

  /// Triggered when the employee taps "OK - CONFIRM & RESUME" in the green popup.
  /// Only at this point is Supabase updated.
  /// Returns:
  /// - `true`: all items in session are found (task completed!).
  /// - `false`: item recorded successfully and more items remain to scan.
  /// - `null`: update failed (keeps item and allows retry).
  Future<bool?> confirmMatchedItem() async {
    final item = _matchedItem;
    if (item == null) return false;

    _isCommitting = true;
    _commitError = null;
    notifyListeners();

    try {
      // 1. Update finding_items in Supabase
      final updatedItem = await _repository.markItemAsFound(
        itemId: item.id,
        foundBy: currentUserId,
      );

      // 2. Update local state
      final idx = _sessionItems.indexWhere((i) => i.id == updatedItem.id);
      if (idx != -1) {
        _sessionItems[idx] = updatedItem;
      }

      // 3. Check if all items in session are found
      if (remainingCount == 0 && _currentSession != null) {
        final completedSession = await _repository.completeSession(_currentSession!.id);
        _currentSession = completedSession;
        _matchedItem = null;
        _isCommitting = false;
        _isScanningPaused = false;
        _lastScannedBarcode = null;
        _lastScannedTime = null;
        notifyListeners();
        return true; // All items found -> task completed!
      }

      // 4. Resume scanning automatically
      _matchedItem = null;
      _isCommitting = false;
      _isScanningPaused = false;
      _lastScannedBarcode = null;
      _lastScannedTime = null;
      notifyListeners();
      return false;
    } catch (e) {
      _isCommitting = false;
      _commitError = e.toString();
      notifyListeners();
      return null; // Error -> allow retry
    }
  }

  /// Operator dismisses the matched item modal without confirming (e.g. flag discrepancy)
  void dismissMatchedModal() {
    _matchedItem = null;
    _commitError = null;
    _isScanningPaused = false;
    _lastScannedBarcode = null;
    _lastScannedTime = null;
    notifyListeners();
  }

  // -------------------------------------------------------------
  // Section 3: Summary, Search & Filter State
  // -------------------------------------------------------------
  String _searchQuery = '';
  String _summaryFilter = 'all'; // 'all', 'found', 'pending'

  String get searchQuery => _searchQuery;
  String get summaryFilter => _summaryFilter;

  void setSearchQuery(String q) {
    _searchQuery = q.trim().toLowerCase();
    notifyListeners();
  }

  void setSummaryFilter(String filter) {
    if (_summaryFilter != filter) {
      _summaryFilter = filter;
      notifyListeners();
    }
  }

  List<FindingItem> get filteredSummaryItems {
    return _sessionItems.where((item) {
      final matchesQuery = _searchQuery.isEmpty ||
          item.productBarcode.toLowerCase().contains(_searchQuery);
      final matchesStatus = _summaryFilter == 'all' ||
          (_summaryFilter == 'found' && item.isFound) ||
          (_summaryFilter == 'pending' && !item.isFound);
      return matchesQuery && matchesStatus;
    }).toList();
  }

  /// Re-opens task for remaining unfound SKUs
  void reopenTaskForPendingSKUs() {
    final pendingBarcodes = _sessionItems
        .where((i) => !i.isFound)
        .map((i) => i.productBarcode)
        .toList();

    _queuedBarcodes.clear();
    _queuedBarcodes.addAll(pendingBarcodes);
    _taskNameController.text = '${_currentSession?.taskName ?? 'Task'} - Rescan';
    notifyListeners();
  }

  @override
  void dispose() {
    _taskNameController.dispose();
    _manualBarcodeController.dispose();
    _bulkTextController.removeListener(_onBulkInputChanged);
    _bulkTextController.dispose();
    _cameraController?.dispose();
    _hudTimer?.cancel();
    _unmatchedTimer?.cancel();
    super.dispose();
  }
}

