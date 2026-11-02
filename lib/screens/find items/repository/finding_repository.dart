import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../constants/api_constants.dart';
import '../model/finding_item_model.dart';
import '../model/finding_session_model.dart';

class FindingException implements Exception {
  final String message;
  const FindingException(this.message);
  @override
  String toString() => message;
}

class FindingRepository {
  final SupabaseClient _client;

  FindingRepository(this._client);

  /// Creates a new finding session in `finding_sessions` and bulk inserts its queued items into `finding_items`.
  Future<({FindingSession session, List<FindingItem> items})> createSessionWithItems({
    required String taskName,
    required List<String> barcodes,
    required String createdBy,
  }) async {
    try {
      // 1. Create the session with status 'active'
      final sessionInsertData = await _client
          .from(ApiConstants.findingSessionsTable)
          .insert({
            'task_name': taskName.trim(),
            'status': 'active',
            'created_by': createdBy,
            'created_at': DateTime.now().toIso8601String(),
          })
          .select()
          .single();

      final session = FindingSession.fromMap(sessionInsertData);

      // 2. Bulk insert all target item barcodes
      final nowStr = DateTime.now().toIso8601String();
      final itemsPayload = barcodes.map((b) => {
        'session_id': session.id,
        'product_barcode': b.trim().toUpperCase(),
        'status': 'pending',
        'created_at': nowStr,
      }).toList();

      final itemsInsertData = await _client
          .from(ApiConstants.findingItemsTable)
          .insert(itemsPayload)
          .select();

      final items = (itemsInsertData as List)
          .map((m) => FindingItem.fromMap(m as Map<String, dynamic>))
          .toList();

      return (session: session, items: items);
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to initialize finding task: $e');
    }
  }

  /// Fetches all items belonging to a finding session.
  Future<List<FindingItem>> fetchSessionItems(String sessionId) async {
    try {
      final data = await _client
          .from(ApiConstants.findingItemsTable)
          .select()
          .eq('session_id', sessionId)
          .order('created_at', ascending: true);

      return (data as List)
          .map((m) => FindingItem.fromMap(m as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to load session items: $e');
    }
  }

  /// Updates a matched finding_item record after employee presses OK:
  /// status = 'found', found_at = current timestamp, found_by = authenticated user ID.
  Future<FindingItem> markItemAsFound({
    required String itemId,
    required String foundBy,
  }) async {
    try {
      final nowStr = DateTime.now().toIso8601String();
      final updatedData = await _client
          .from(ApiConstants.findingItemsTable)
          .update({
            'status': 'found',
            'found_at': nowStr,
            'found_by': foundBy,
          })
          .eq('id', itemId)
          .select()
          .single();

      return FindingItem.fromMap(updatedData);
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to commit item update: $e');
    }
  }

  /// Updates finding_sessions record when all items are found:
  /// status = 'completed', completed_at = current timestamp.
  Future<FindingSession> completeSession(String sessionId) async {
    try {
      final nowStr = DateTime.now().toIso8601String();
      final updatedData = await _client
          .from(ApiConstants.findingSessionsTable)
          .update({
            'status': 'completed',
            'completed_at': nowStr,
          })
          .eq('id', sessionId)
          .select()
          .single();

      return FindingSession.fromMap(updatedData);
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to complete session: $e');
    }
  }

  /// Deletes a specific item by session ID and barcode from `finding_items`.
  Future<void> deleteSessionItem({
    required String sessionId,
    required String barcode,
  }) async {
    try {
      await _client
          .from(ApiConstants.findingItemsTable)
          .delete()
          .eq('session_id', sessionId)
          .eq('product_barcode', barcode.trim().toUpperCase());
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to delete item from Supabase: $e');
    }
  }

  /// Deletes all items belonging to a finding session from `finding_items`.
  Future<void> clearAllSessionItems(String sessionId) async {
    try {
      await _client
          .from(ApiConstants.findingItemsTable)
          .delete()
          .eq('session_id', sessionId);
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to clear session items from Supabase: $e');
    }
  }

  /// Deletes an active session and all its items from Supabase.
  Future<void> deleteSession(String sessionId) async {
    try {
      await _client
          .from(ApiConstants.findingItemsTable)
          .delete()
          .eq('session_id', sessionId);

      await _client
          .from(ApiConstants.findingSessionsTable)
          .delete()
          .eq('id', sessionId);
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to delete session from Supabase: $e');
    }
  }

  /// Fetches the latest active session for this user, if any.
  Future<FindingSession?> fetchActiveSession(String createdBy) async {
    try {
      final data = await _client
          .from(ApiConstants.findingSessionsTable)
          .select()
          .eq('status', 'active')
          .eq('created_by', createdBy)
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (data == null) return null;
      return FindingSession.fromMap(data);
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to fetch active session: $e');
    }
  }

  /// Adds additional item barcodes to an existing active session.
  Future<List<FindingItem>> addItemsToSession({
    required String sessionId,
    required List<String> barcodes,
  }) async {
    try {
      final nowStr = DateTime.now().toIso8601String();
      final itemsPayload = barcodes.map((b) => {
        'session_id': sessionId,
        'product_barcode': b.trim().toUpperCase(),
        'status': 'pending',
        'created_at': nowStr,
      }).toList();

      final itemsInsertData = await _client
          .from(ApiConstants.findingItemsTable)
          .insert(itemsPayload)
          .select();

      return (itemsInsertData as List)
          .map((m) => FindingItem.fromMap(m as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw FindingException(e.message);
    } catch (e) {
      throw FindingException('Failed to add items to session: $e');
    }
  }
}

