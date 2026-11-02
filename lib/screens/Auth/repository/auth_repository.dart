import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../constants/app_constants.dart';

class AuthRepository {
  final SupabaseClient _client;

  AuthRepository(this._client);

  Future<AuthResponse> login({
    required String phone,
    required String password,
  }) async {
    final cleanedPhone = phone.trim().replaceAll(RegExp(r'\s+'), '');
    final digitsOnly = cleanedPhone.replaceAll(RegExp(r'\D'), '');

    // 1. Direct email if user typed an email address
    if (cleanedPhone.contains('@')) {
      return await _client.auth.signInWithPassword(
        email: cleanedPhone,
        password: password,
      );
    }

    // List of candidate emails to try
    final candidateEmails = <String>[];

    if (digitsOnly.isNotEmpty) {
      candidateEmails.add('$digitsOnly${AppConstants.internalEmailDomain}');

      if (digitsOnly.length == 12 && digitsOnly.startsWith('91')) {
        candidateEmails.add(
            '${digitsOnly.substring(2)}${AppConstants.internalEmailDomain}');
      } else if (digitsOnly.length == 10) {
        candidateEmails
            .add('91$digitsOnly${AppConstants.internalEmailDomain}');
      }
    }

    final cleanAlphaNum =
        cleanedPhone.toLowerCase().replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
    if (cleanAlphaNum.isNotEmpty &&
        !candidateEmails
            .contains('$cleanAlphaNum${AppConstants.internalEmailDomain}')) {
      candidateEmails.add('$cleanAlphaNum${AppConstants.internalEmailDomain}');
    }

    AuthException? lastAuthException;
    for (final email in candidateEmails) {
      try {
        return await _client.auth.signInWithPassword(
          email: email,
          password: password,
        );
      } on AuthException catch (e) {
        lastAuthException = e;
      } catch (_) {
        // Continue to next candidate
      }
    }

    if (lastAuthException != null) {
      throw lastAuthException;
    }
    throw const AuthException(AppConstants.invalidCredentialsError);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}

