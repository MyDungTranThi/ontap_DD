class UserModel {
  final int? id;
  final String email;
  final String password;
  final String studentId;
  final String fullName;
  final String gender;

  UserModel({
    this.id,
    required this.email,
    required this.password,
    required this.studentId,
    required this.fullName,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'student_id': studentId,
      'full_name': fullName,
      'gender': gender,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      email: map['email'],
      password: map['password'],
      studentId: map['student_id'],
      fullName: map['full_name'],
      gender: map['gender'],
    );
  }
}
