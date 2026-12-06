import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this.auth, this.firestore);

  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      firestore.collection('users');

  Future<AppUserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = AppUserModel(
      uid: credential.user!.uid,
      name: name,
      email: email,
      role: 'petani',
    );
    await _users.doc(user.uid).set({
      ...user.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });
    return user;
  }

  Future<AppUserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _getUser(credential.user!.uid);
  }

  Future<void> logout() => auth.signOut();

  Future<AppUserModel?> getCurrentUser() async {
    final user = auth.currentUser;
    if (user == null) return null;
    return _getUser(user.uid);
  }

  Future<AppUserModel> _getUser(String uid) async {
    final doc = await _users.doc(uid).get();
    final data = doc.data();
    if (data == null) {
      throw Exception('Data pengguna tidak ditemukan.');
    }
    return AppUserModel.fromMap(uid, data);
  }
}
