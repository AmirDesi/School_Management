import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/user_model.dart';
import '../../data/services/api_client.dart';

class AuthProvider extends ChangeNotifier {
  final ApiClient _apiClient;

  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  AuthProvider({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient() {
    const previewRole = String.fromEnvironment('PREVIEW_ROLE');
    if (previewRole.isNotEmpty) {
      final role = UserRoleType.fromCode(previewRole);
      _currentUser = UserModel(
        id: 'preview_user',
        fullName: role == UserRoleType.student ? 'امیرعلی رضایی' : 'دکتر محمدرضا صادقی',
        nationalId: '0012345678',
        phoneNumber: '09121112233',
        activeRole: role,
        availableRoles: [role],
        gradeClass: role == UserRoleType.student ? 'پایه یازدهم تجربی • کلاس ۲۰۱' : null,
      );
    } else {
      _restoreSession();
    }
  }

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  ApiClient get apiClient => _apiClient;

  Future<void> _restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConstants.tokenKey);
    final userJson = prefs.getString(AppConstants.userKey);
    if (token != null && userJson != null) {
      _apiClient.setAccessToken(token);
      _currentUser = UserModel.fromJson(
        jsonDecode(userJson) as Map<String, dynamic>,
      );
      notifyListeners();
    }
  }

  /// Production login against backend `/auth/login` endpoint
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _apiClient.post(
        '/auth/login',
        body: {'username': username, 'password': password},
      );

      final token = res['access_token']?.toString() ?? '';
      final userMap = res['user'] as Map<String, dynamic>?;
      if (token.isEmpty || userMap == null) {
        throw const ApiException(500, 'پاسخ نامعتبر از سرور احراز هویت');
      }

      _apiClient.setAccessToken(token);
      _currentUser = UserModel.fromJson(userMap);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.tokenKey, token);
      await prefs.setString(AppConstants.userKey, jsonEncode(_currentUser!.toJson()));

      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage = 'عدم دسترسی به سرور. لطفاً اتصال اینترنت خود را بررسی کنید.';
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  /// Switch between roles legitimately assigned to the authenticated user by backend
  Future<void> switchAssignedRole(UserRoleType targetRole) async {
    if (_currentUser == null || !_currentUser!.availableRoles.contains(targetRole)) {
      return;
    }
    _currentUser = _currentUser!.copyWith(activeRole: targetRole);
    notifyListeners();
  }

  void switchChild(String childName) {
    if (_currentUser != null && _currentUser!.activeRole == UserRoleType.parent) {
      _currentUser = _currentUser!.copyWith(activeChild: childName);
      notifyListeners();
    }
  }

  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/logout');
    } catch (_) {
      // Clear local session regardless of network state
    }
    _apiClient.setAccessToken(null);
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.remove(AppConstants.userKey);
    notifyListeners();
  }
}
