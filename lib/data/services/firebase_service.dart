// TODO: Implementasi FirebaseService
//
// Singleton wrapper untuk semua interaksi Firebase:
// - FirebaseAuth
// - FirebaseFirestore
// - FirebaseDatabase (Realtime Database)
// - FirebaseStorage (opsional)
//
// Pola singleton: FirebaseService.instance
//
// Referensi path: gunakan konstanta dari FirebasePaths, jangan hardcode.

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  FirebaseService._();
  static final FirebaseService instance = FirebaseService._();

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseDatabase database = FirebaseDatabase.instance;

  // TODO: implementasi method-method:
  // Auth:
  //   - signInWithEmail(email, password)
  //   - registerWithEmail(email, password)
  //   - signOut()
  //   - Stream<User?> get authStateChanges
  //
  // Firestore:
  //   - getUserById(uid)
  //   - createUserDocument(UserModel)
  //   - updateUserDocument(uid, data)
  //   - createOrder(data)
  //   - watchOrdersByCustomer(customerId)
  //   - watchPendingOrders()
  //   - watchOrder(orderId)
  //   - updateOrder(orderId, data)
  //
  // Realtime Database:
  //   - updateDriverLocation(uid, lat, lng)
  //   - watchDriverLocation(uid)
}
