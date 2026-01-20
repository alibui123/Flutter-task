import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';

class WaitlistService {
  final SupabaseClient _supabase = SupabaseConfig.client;

  Future<Map<String, dynamic>> addToWaitlist(String email) async {
    try {
      final normalizedEmail = email.trim().toLowerCase();
      
      await _supabase.from('waitlist').insert({
        'email': normalizedEmail,
      });

      return {
        'success': true,
        'message': 'Successfully joined the waitlist!',
      };
    } on PostgrestException catch (e) {
      if (e.code == '23505') {
        return {
          'success': false,
          'message': 'This email is already on the waitlist.',
        };
      }
      
      if (e.code == '23514') {
        return {
          'success': false,
          'message': 'Please enter a valid email address.',
        };
      }
      
      return {
        'success': false,
        'message': 'An error occurred. Please try again.',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error. Please check your internet.',
      };
    }
  }
}