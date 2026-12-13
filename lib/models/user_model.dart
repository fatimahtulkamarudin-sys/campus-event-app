class UserModel {
  final String uid;
  final String name;
  final String email;
  final String studentId;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.studentId,
  });

  // Converts the student's info into a format Firestore can save
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'studentId': studentId,
    };
  }

  // Converts saved Firestore data back into a UserModel
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      studentId: map['studentId'] ?? '',
    );
  }
}