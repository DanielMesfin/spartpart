import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase/supabase.dart' as supabase;
import '../../features/auth/models/user_model.dart';
import '../config/supabase_config.dart';
import '../utils/logger_service.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  late final SupabaseClient _client;

  // Table names
  static const String usersTable = 'users';
  static const String profilesTable = 'profiles';

  factory SupabaseService() {
    return _instance;
  }

  SupabaseService._internal() {
    _client = SupabaseConfig.client;
  }

  // Getters
  SupabaseClient get client => _client;
  GoTrueClient get auth => _client.auth;
  PostgrestClient get db => _client.rest;
  RealtimeChannel get realtime => _client.channel('public');

  // ========== Authentication Methods ==========

  /// Sign up a new user with email and password
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    String? phone,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {
        'name': name,
        'email': email,
        if (phone != null) 'phone': phone,
      },
    );

    if (response.user != null) {
      // Create user profile
      await _client.from(profilesTable).upsert({
        'id': response.user!.id,
        'email': email,
        'name': name,
        if (phone != null) 'phone': phone,
        'created_at': DateTime.now().toIso8601String(),
      });
    }

    return response;
  }

  /// Sign in with email and password
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Sign out the current user
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// Get the current user's session
  Session? get currentSession => _client.auth.currentSession;

  /// Get the current user
  User? get currentUser => _client.auth.currentUser;

  /// Check if user is signed in
  bool get isSignedIn => _client.auth.currentSession != null;

  /// Reset password
  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  /// Update user password
  Future<void> updatePassword(String newPassword) async {
    await _client.auth.updateUser(
      UserAttributes(password: newPassword),
    );
  }

  // ========== User Profile Methods ==========

  /// Get current user's profile
  Future<UserModel?> getCurrentUserProfile() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final response = await _client
        .from(profilesTable)
        .select()
        .eq('id', user.id)
        .single();

    return UserModel.fromJson(response);
  }

  /// Update user profile
  Future<void> updateUserProfile({
    required String userId,
    String? name,
    String? phone,
    String? address,
    String? profileImage,
  }) async {
    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };

    if (name != null) updates['name'] = name;
    if (phone != null) updates['phone'] = phone;
    if (address != null) updates['address'] = address;
    if (profileImage != null) updates['profile_image'] = profileImage;

    await _client
        .from(profilesTable)
        .update(updates)
        .eq('id', userId);
  }

  // ========== Database Operations ==========

  /// Generic method to fetch data from a table
  Future<List<Map<String, dynamic>>> fetchData({
    required String tableName,
    String? filterColumn,
    dynamic filterValue,
    int? limit,
    int? offset,
  }) async {
    try {
      // Create the base query
      final query = _client.from(tableName).select();
      
      // Apply filter if provided
      final filteredQuery = filterColumn != null && filterValue != null
          ? query.eq(filterColumn, filterValue)
          : query;
      
      // Apply pagination if needed
      final paginatedQuery = limit != null 
          ? (offset != null 
              ? filteredQuery.range(offset, offset + limit - 1)
              : filteredQuery.limit(limit))
          : filteredQuery;
      
      // Execute the query and handle the response
      final response = await paginatedQuery;
      
      if (response is List) {
        return List<Map<String, dynamic>>.from(response);
      }
      return [];
    } catch (e) {
      LoggerService.error('Error fetching data: $e');
      rethrow;
    }
  }

  /// Insert data into a table
  Future<Map<String, dynamic>> insertData({
    required String tableName,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _client.from(tableName).insert(data).select().single();
      return Map<String, dynamic>.from(response);
    } catch (e) {
      LoggerService.error('Error inserting data: $e');
      rethrow;
    }
  }

  /// Update data in a table
  Future<Map<String, dynamic>> updateData({
    required String tableName,
    required String id,
    required Map<String, dynamic> updates,
  }) async {
    try {
      final response = await _client
          .from(tableName)
          .update(updates)
          .eq('id', id)
          .select()
          .single();
      return Map<String, dynamic>.from(response);
    } catch (e) {
      LoggerService.error('Error updating data: $e');
      rethrow;
    }
  }

  /// Delete data from a table
  Future<void> deleteData({
    required String tableName,
    required String id,
  }) async {
    await _client.from(tableName).delete().eq('id', id);
  }

  // ========== Realtime Subscriptions ==========

  /// Subscribe to realtime changes in a table
  RealtimeChannel subscribeToTable(String tableName, String event, void Function(dynamic) callback) {
    final channel = _client.channel('$tableName-changes');
    
    channel.onPostgresChanges(
      event: supabase.PostgresChangeEvent.all,
      schema: 'public',
      table: tableName,
      callback: (payload) {
        callback(payload);
      },
    ).subscribe();

    return channel;
  }
}
