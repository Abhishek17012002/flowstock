import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../constants/api_constants.dart';
import '../../../constants/app_constants.dart';
import '../model/registration_model.dart';

class RegistrationException implements Exception {
  final String message;
  const RegistrationException(this.message);
  @override
  String toString() => message;
}

class RegistrationRepository {
  final SupabaseClient _client;
  RegistrationRepository(this._client);

  static const _table = ApiConstants.registrationTable;

  Future<Registration> register({
    required String email,
    required String password,
    required String userId,
    required String fullName,
    required String phoneNumber,
  }) async {
    try {
      final res = await _client.auth.signUp(
        email: email,
        password: password,
        data: {
          'user id': userId.trim(),
          'full name': fullName.trim(),
          'phone number': phoneNumber.trim(),
        },
      );
      final user = res.user;
      if (user == null) {
        throw const RegistrationException(AppConstants.signUpFailedError);
      }

      final registration = Registration(
        id: user.id,
        userId: userId.trim(),
        fullName: fullName.trim(),
        phoneNumber: phoneNumber.trim(),
      );

      final data = await _client
          .from(_table)
          .insert(registration.toMap())
          .select()
          .single();

      return Registration.fromMap(data);
    } on AuthException catch (e) {
      throw RegistrationException(e.message);
    } on PostgrestException catch (e) {
      throw RegistrationException(_mapPostgrestError(e));
    }
  }

  Future<Registration?> getCurrentProfile() async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return null;

    final data =
        await _client.from(_table).select().eq('id', uid).maybeSingle();
    return data == null ? null : Registration.fromMap(data);
  }

  Future<Registration> updateProfile(Registration reg) async {
    try {
      final data = await _client
          .from(_table)
          .update({
            'user id': reg.userId,
            'full name': reg.fullName,
            'phone number': reg.phoneNumber,
          })
          .eq('id', reg.id)
          .select()
          .single();
      return Registration.fromMap(data);
    } on PostgrestException catch (e) {
      throw RegistrationException(_mapPostgrestError(e));
    }
  }

  String _mapPostgrestError(PostgrestException e) {
    if (e.code == '23505') {
      final msg = '${e.message} ${e.details}'.toLowerCase();
      if (msg.contains('user id')) return AppConstants.userIdTakenError;
      if (msg.contains('phone number')) {
        return AppConstants.phoneRegisteredError;
      }
      return AppConstants.duplicateValueError;
    }
    if (e.code == '23514') return AppConstants.fieldsEmptyError;
    if (e.code == '42501') return AppConstants.rlsPolicyError;
    return e.message;
  }
}
