import 'dart:convert';
import 'dart:core';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/models/address_model.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/auth/data/datasources/auth_remote_data_source.dart' as _firebaseAuth;
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';

class AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSource({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  // Sign In  
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Create an account in firebaseAuth
  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Save user data in firestore
  Future<void> saveUserData({
    required String uid,
    required String name,
    required String email,
    String? phone,
    List<AddressModel>? address,
    required List<String> preferredGenres,
    required String favoriteAuthor,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'preferredGenres': preferredGenres,
      'favoriteAuthor': favoriteAuthor,
    });
  }

  // Get User Data from fireStore
  Future<Map<String, dynamic>> getUserData(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    final data = doc.data();

    if (data == null) {
      throw Exception('User data not found');
    }
    return data;
  }
  Future<void> updateUserData(UserModel updatedUser) async {
    await _firestore.collection('users').doc(updatedUser.uid).update({
        'name': updatedUser.name,
        'phone': updatedUser.phone,
        'address': updatedUser.address?.map((e) => e.toJson()).toList(),
        // 'favoriteBooks': updatedUser.favoriteBooks?.map((e) => e.toJson()).toList(), 
      });
  }

  Future<void> signOut() async {
    print('--- SIGN OUT CALLED ---');
    await _firebaseAuth.signOut();
    await SharedPrefsHelper.clearUser();
    print('--- USER CLEARED: ${await SharedPrefsHelper.getUser()} ---');
  }
}
