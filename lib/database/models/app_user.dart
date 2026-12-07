/// Firestore data model for a user document inside `users/{authId}`.
class AppUser {
  String? authId;
  String? fullName;
  String? email;
  String? mobileNumber;

  AppUser({
    this.authId,
    this.fullName,
    this.email,
    this.mobileNumber,
  });

  AppUser.fromFireStore(Map<String, dynamic>? data)
    : this(
        authId: data?['authId'] as String?,
        fullName: data?['fullName'] as String?,
        email: data?['email'] as String?,
        mobileNumber: data?['mobileNumber'] as String?,
      );

  Map<String, dynamic> toFireStore() {
    return {
      'authId': authId,
      'fullName': fullName,
      'email': email,
      'mobileNumber': mobileNumber,
    };
  }
}
