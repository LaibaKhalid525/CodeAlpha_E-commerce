import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  Future<String> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required bool isSeller,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;

      UserModel newUser = UserModel(
        uid: uid,
        email: email,
        name: name,
        isSeller: isSeller,
      );

      await _firestore.collection('users').doc(uid).set(newUser.toMap());

      return 'success';
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'FirebaseAuth Error';
    } catch (e) {
      return 'Unexpected Error';
    }
  }

 Future<String> signInWithEmail({
  required String email,
  required String password,
}) async {
  try {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return 'success';
  } on FirebaseAuthException catch (e) {
    return e.message ?? 'Login Error';
  } catch (e) {
    return 'Unexpected Error';
  }
}


  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<UserModel?> fetchUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }
}


  signInWithEmailAndPassword(String trim, String trim2) {}