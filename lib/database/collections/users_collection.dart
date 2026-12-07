import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo_app/database/models/app_user.dart';

/// Firestore collection helper for managing user documents in `users`.
class UsersCollection {
  CollectionReference<AppUser> getUsersCollection() {
    final db = FirebaseFirestore.instance;
    return db
        .collection('users')
        .withConverter<AppUser>(
          fromFirestore: (snapshot, options) =>
              AppUser.fromFireStore(snapshot.data()),
          toFirestore: (user, options) => user.toFireStore(),
        );
  }

  Future<void> createUser(AppUser user) {
    return getUsersCollection().doc(user.authId).set(user);
  }

  Future<AppUser?> getUser(String uid) async {
    final snapshot = await getUsersCollection().doc(uid).get();
    return snapshot.data();
  }
}
