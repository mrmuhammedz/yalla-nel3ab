import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:yalla_nel3ab/models/user_dm.dart';

class AuthService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;
  Future<void>? _googleInitialization;

  AuthService({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
    GoogleSignIn? googleSignIn,
  }) : _auth = firebaseAuth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  User? get currentUser => _auth.currentUser;

  Future<void> initGoogleSignIn() {
    return _googleInitialization ??= _googleSignIn.initialize();
  }

  Future<UserDm?> restoreSession() async {
    return _guard(() async {
      final user = currentUser;
      if (user == null) return null;
      return _loadOrCreateUser(user);
    });
  }

  Future<UserDm?> signInWithGoogle({Role? initialRole}) async {
    return _guard(() async {
      await initGoogleSignIn();
      GoogleSignInAccount account;
      try {
        account = await _googleSignIn.authenticate();
      } on GoogleSignInException catch (error) {
        if (error.code == GoogleSignInExceptionCode.canceled) return null;
        rethrow;
      }
      final idToken = account.authentication.idToken;
      if (idToken == null) throw const AuthException('missing-google-token');

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final result = await _auth.signInWithCredential(credential);
      final user = result.user;
      if (user == null) throw const AuthException('missing-user');
      return _loadOrCreateUser(user, initialRole: initialRole);
    });
  }

  Future<UserDm> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return _guard(() async {
      final result = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = result.user;
      if (user == null) throw const AuthException('missing-user');
      return _loadOrCreateUser(user);
    });
  }

  Future<UserDm> createUserWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
    required String phone,
    required Role role,
  }) async {
    return _guard(() async {
      final result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = result.user;
      if (user == null) throw const AuthException('missing-user');
      await user.updateDisplayName(name.trim());
      return _loadOrCreateUser(
        user,
        initialRole: role,
        phone: phone.trim(),
        name: name.trim(),
      );
    });
  }

  Future<UserDm> completeAccountSetup(Role role) async {
    return _guard(() async {
      final user = currentUser;
      if (user == null) throw const AuthException('not-authenticated');
      final reference = _firestore.collection('users').doc(user.uid);
      return _firestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(reference);
        final data = snapshot.data() ?? _baseUserData(user);
        final currentRole = RoleValue.fromValue(data['role']);
        if (currentRole != null && currentRole != role) {
          throw const AuthException('role-already-selected');
        }
        final updated = {...data, 'role': role.value};
        transaction.set(reference, updated, SetOptions(merge: true));
        return UserDm.fromJson(updated);
      });
    });
  }

  Future<void> sendPasswordResetEmail(String email) =>
      _guard(() => _auth.sendPasswordResetEmail(email: email.trim()));

  Future<UserDm> updateProfile({
    required String name,
    required String phone,
  }) async {
    return _guard(() async {
      final user = currentUser;
      if (user == null) throw const AuthException('not-authenticated');

      final updatedName = name.trim();
      final updatedPhone = phone.trim();
      await user.updateDisplayName(updatedName);

      final reference = _firestore.collection('users').doc(user.uid);
      await reference.set({
        'name': updatedName,
        'phone': updatedPhone,
      }, SetOptions(merge: true));

      final snapshot = await reference.get();
      return UserDm.fromJson(snapshot.data() ?? {});
    });
  }

  Future<void> sendEmailUpdateVerification(String email) => _guard(
    () async {
      final user = currentUser;
      if (user == null) throw const AuthException('not-authenticated');
      await user.verifyBeforeUpdateEmail(email.trim());
    },
  );

  Future<void> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) => _guard(() async {
    final user = currentUser;
    final email = user?.email;
    if (user == null || email == null) {
      throw const AuthException('password-provider-unavailable');
    }

    final credential = EmailAuthProvider.credential(
      email: email,
      password: currentPassword,
    );
    await user.reauthenticateWithCredential(credential);
    await user.updatePassword(newPassword);
  });

  Future<void> signOut() async {
    await _guard(() async {
      await _auth.signOut();
      await _googleSignIn.signOut();
    });
  }

  Future<UserDm> _loadOrCreateUser(
    User user, {
    Role? initialRole,
    String? phone,
    String? name,
  }) async {
    final reference = _firestore.collection('users').doc(user.uid);
    return _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(reference);
      if (snapshot.exists) {
        final data = snapshot.data() ?? <String, dynamic>{};
        if (user.email != null && data['email'] != user.email) {
          final updated = {...data, 'email': user.email};
          transaction.set(reference, updated, SetOptions(merge: true));
          return UserDm.fromJson(updated);
        }
        return UserDm.fromJson(data);
      }
      final data = {
        ..._baseUserData(user),
        'name': name ?? user.displayName ?? '',
        'phone': phone,
        'role': initialRole?.value,
      };
      transaction.set(reference, data);
      return UserDm.fromJson(data);
    });
  }

  Map<String, dynamic> _baseUserData(User user) => {
    'id': user.uid,
    'name': user.displayName ?? '',
    'email': user.email ?? '',
    'phone': user.phoneNumber,
    'photoUrl': user.photoURL,
    'role': null,
  };

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AuthException {
      rethrow;
    } on GoogleSignInException catch (error) {
      throw AuthException('google-${error.code.name}');
    } on FirebaseAuthException catch (error) {
      throw AuthException(error.code);
    } on FirebaseException catch (error) {
      throw AuthException(error.code);
    }
  }
}

class AuthException implements Exception {
  const AuthException(this.code);

  final String code;
}
