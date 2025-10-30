import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sparepart/core/services/supabase_service.dart';
import 'package:sparepart/features/auth/models/user_model.dart';
import 'package:sparepart/core/utils/logger_service.dart';

final _supabase = Supabase.instance.client;

class AuthProvider with ChangeNotifier {
  final SupabaseService _supabaseService = SupabaseService();
  final _secureStorage = const FlutterSecureStorage();
  
  bool _isLoading = false;
  bool _isInitialized = false;
  String? _error;
  UserModel? _user;
  UserModel? _userProfile;
  bool _isAuthenticated = false;
  
  // Getters
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;
  String? get error => _error;
  UserModel? get user => _user;
  UserModel? get userProfile => _userProfile;

  AuthProvider() {
    _init();
  }

  // Initialize auth state
  Future<void> _init() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Load saved session if exists
      await _loadSession();

      // Set up auth state listener
      _supabase.auth.onAuthStateChange.listen((event) {
        LoggerService.debug('Auth state changed: ${event.event}');
        _handleAuthChange(event);
      });

      // Check current session
      final currentUser = _supabase.auth.currentUser;
      if (currentUser != null) {
        _user = UserModel.fromSupabaseUser(currentUser);
        _isAuthenticated = true;
      }
    } catch (e) {
      LoggerService.error('Error initializing auth: $e');
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _handleAuthChange(AuthState state) {
    _isLoading = true;
    _error = null;

    if (state.event == AuthChangeEvent.signedIn) {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        _user = UserModel.fromSupabaseUser(user);
        _isAuthenticated = true;
        _loadUserProfile();
        if (state.session != null) {
          _saveSession(state.session!);
        }
      }
    } else if (state.event == AuthChangeEvent.signedOut) {
      _user = null;
      _userProfile = null;
      _isAuthenticated = false;
      _secureStorage.delete(key: 'supabase_session');
    } else if (state.event == AuthChangeEvent.tokenRefreshed) {
      if (state.session != null) {
        _saveSession(state.session!);
      }
    }
    notifyListeners();
  }

  // Load user profile from database
  Future<void> _loadUserProfile() async {
    if (_user == null) return;
    
    try {
      _isLoading = true;
      notifyListeners();
      
      final profiles = await _supabaseService.fetchData(
        tableName: 'profiles',
        filterColumn: 'id',
        filterValue: _user!.id,
      );
      
      if (profiles.isNotEmpty) {
        _userProfile = UserModel.fromJson(profiles.first);
      }
    } catch (e) {
      LoggerService.error('Failed to load user profile: $e');
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Save session to secure storage
  Future<void> _saveSession(Session session) async {
    try {
      await _secureStorage.write(
        key: 'supabase_session',
        value: jsonEncode({
          'access_token': session.accessToken,
          'refresh_token': session.refreshToken,
          'expires_at': session.expiresAt,
          'token_type': session.tokenType,
          'user': session.user.toJson(),
        }),
      );
    } catch (e) {
      LoggerService.error('Failed to save session: $e');
    }
  }
  
  // Load session from secure storage
  Future<void> _loadSession() async {
    try {
      final sessionString = await _secureStorage.read(key: 'supabase_session');
      if (sessionString != null) {
        final sessionMap = jsonDecode(sessionString) as Map<String, dynamic>;
        
        // Recover the session using the access token
        await _supabase.auth.setSession(sessionMap['access_token'] as String);
      }
    } catch (e) {
      LoggerService.error('Failed to load session: $e');
      await _secureStorage.delete(key: 'supabase_session');
    }
  }

  // Sign in with email and password
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final response = await _supabaseService.signInWithEmail(
        email: email.trim(),
        password: password,
      );
      
      if (response.user != null) {
        // Convert the Supabase User to our UserModel
        _user = UserModel.fromSupabaseUser(response.user!);
        _userProfile = _user; // Both are now UserModel instances
        _isAuthenticated = true;
        _isAuthenticated = true;
        await _loadUserProfile();
      }
    } on AuthException catch (e) {
      _error = _getAuthErrorMessage(e.message);
      rethrow;
    } catch (e) {
      _error = 'An unexpected error occurred. Please try again.';
      LoggerService.error('Sign in error: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Sign up with email and password
  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
    String? phone,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _supabaseService.signUpWithEmail(
        email: email,
        password: password,
        name: name,
        phone: phone,
      );
      return true;
    } on AuthException catch (e) {
      _error = e.message;
      LoggerService.error('Sign up error: ${e.message}');
      return false;
    } catch (e) {
      _error = 'An unexpected error occurred';
      LoggerService.error('Unexpected sign up error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
      _user = null;
      _isAuthenticated = false;
      await _secureStorage.delete(key: 'supabase_session');
    } catch (e) {
      LoggerService.error('Error signing out: $e');
      _error = e.toString();
      rethrow;
    } finally {
      notifyListeners();
    }
  }

  // Reset password
  Future<bool> resetPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _supabaseService.resetPassword(email);
      return true;
    } on AuthException catch (e) {
      _error = e.message;
      LoggerService.error('Reset password error: ${e.message}');
      return false;
    } catch (e) {
      _error = 'Failed to send reset password email';
      LoggerService.error('Unexpected reset password error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Update user profile
  Future<bool> updateProfile({
    String? name,
    String? phone,
    String? address,
    String? profileImage,
  }) async {
    if (_user == null) return false;
    
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _supabaseService.updateUserProfile(
        userId: _user!.id,
        name: name,
        phone: phone,
        address: address,
        profileImage: profileImage,
      );
      
      // Reload user profile
      await _loadUserProfile();
      return true;
    } catch (e) {
      _error = 'Failed to update profile';
      LoggerService.error('Update profile error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Get user-friendly error messages
  String _getAuthErrorMessage(String message) {
    if (message.contains('Invalid login credentials')) {
      return 'Invalid email or password. Please try again.';
    } else if (message.contains('User already registered')) {
      return 'An account with this email already exists.';
    } else if (message.contains('Email not confirmed')) {
      return 'Please verify your email before signing in.';
    } else if (message.contains('Invalid email')) {
      return 'Please enter a valid email address.';
    } else if (message.contains('Password should be at least 6 characters')) {
      return 'Password must be at least 6 characters long.';
    } else {
      return message;
    }
  }
}
