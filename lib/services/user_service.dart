import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _collectionName = 'users';

  // Get reference to users collection
  static CollectionReference get _usersCollection =>
      _firestore.collection(_collectionName);

  // Add a new user to Firebase
  static Future<String> addUser(UserModel user) async {
    try {
      DocumentReference docRef = await _usersCollection.add(user.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add user: $e');
    }
  }

  // Get all users from Firebase
  static Future<List<UserModel>> getAllUsers() async {
    try {
      QuerySnapshot querySnapshot = await _usersCollection
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => UserModel.fromDocument(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  // Get users as a stream for real-time updates
  static Stream<List<UserModel>> getUsersStream() {
    return _usersCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UserModel.fromDocument(doc))
            .toList());
  }

  // Update a user
  static Future<void> updateUser(String userId, UserModel user) async {
    try {
      await _usersCollection.doc(userId).update(user.toMap());
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  // Delete a user
  static Future<void> deleteUser(String userId) async {
    try {
      await _usersCollection.doc(userId).delete();
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  // Get a single user by ID
  static Future<UserModel?> getUserById(String userId) async {
    try {
      DocumentSnapshot doc = await _usersCollection.doc(userId).get();
      if (doc.exists) {
        return UserModel.fromDocument(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user: $e');
    }
  }

  // Search users by name
  static Future<List<UserModel>> searchUsersByName(String name) async {
    try {
      QuerySnapshot querySnapshot = await _usersCollection
          .where('name', isGreaterThanOrEqualTo: name)
          .where('name', isLessThanOrEqualTo: '$name\uf8ff')
          .get();

      return querySnapshot.docs
          .map((doc) => UserModel.fromDocument(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to search users: $e');
    }
  }
}
