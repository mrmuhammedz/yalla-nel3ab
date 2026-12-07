import 'package:flutter/foundation.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';
import 'package:yalla_nel3ab/services/auth_service.dart';

enum AuthStatus { restoring, signedOut, needsAccountType, signedIn, error }

class UserProvider extends ChangeNotifier {
  final AuthService _authService;
  UserDm? _user;
  bool _isLoading = false;
  String? _errorCode;
  AuthStatus _status = AuthStatus.restoring;

  UserProvider({required this._authService});

  UserDm? get user => _user;

  bool get isLoading => _isLoading;

  String? get errorCode => _errorCode;

  AuthStatus get status => _status;

  void clearError() {
    if (_errorCode == null) return;
    _errorCode = null;
    notifyListeners();
  }

  Future<void> restoreSession() async {
    try {
      _setUser(await _authService.restoreSession());
    } catch (error) {
      _errorCode = _codeFor(error);
      _status = AuthStatus.error;
      notifyListeners();
    }
  }

  Future<UserDm?> signInWithGoogle({Role? initialRole}) =>
      _run(() => _authService.signInWithGoogle(initialRole: initialRole));

  Future<UserDm?> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) => _run(
    () => _authService.loginWithEmailAndPassword(
      email: email,
      password: password,
    ),
  );

  Future<UserDm?> createUserWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
    required String phone,
    required Role role,
  }) => _run(
    () => _authService.createUserWithEmailAndPassword(
      name: name,
      email: email,
      password: password,
      phone: phone,
      role: role,
    ),
  );

  Future<UserDm?> completeAccountSetup(Role role) =>
      _run(() => _authService.completeAccountSetup(role));

  Future<UserDm?> updateProfile({
    required String name,
    required String phone,
  }) => _run(() => _authService.updateProfile(name: name, phone: phone));

  Future<void> sendEmailUpdateVerification(String email) async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();
    try {
      await _authService.sendEmailUpdateVerification(email);
    } catch (error) {
      _errorCode = _codeFor(error);
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();
    try {
      await _authService.updatePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
    } catch (error) {
      _errorCode = _codeFor(error);
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();
    try {
      await _authService.sendPasswordResetEmail(email);
    } catch (error) {
      _errorCode = _codeFor(error);
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();
    try {
      await _authService.signOut();
      _setUser(null);
    } catch (error) {
      _errorCode = _codeFor(error);
      notifyListeners();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<UserDm?> _run(Future<UserDm?> Function() action) async {
    _isLoading = true;
    _errorCode = null;
    notifyListeners();
    try {
      final user = await action();
      if (user == null) {
        clearError();
      } else {
        _setUser(user);
      }
      return user;
    } catch (error) {
      _errorCode = _codeFor(error);
      if (_authService.currentUser == null) {
        _user = null;
        _status = AuthStatus.signedOut;
      } else {
        _status = AuthStatus.error;
      }
      notifyListeners();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _setUser(UserDm? user) {
    _user = user;
    _errorCode = null;
    _status = user == null
        ? AuthStatus.signedOut
        : user.needsAccountType
        ? AuthStatus.needsAccountType
        : AuthStatus.signedIn;
    notifyListeners();
  }

  String _codeFor(Object error) =>
      error is AuthException ? error.code : 'unknown';
}
