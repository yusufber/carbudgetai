class AuthUserModel {
  final String id;
  final String? displayName;
  final String? email;
  final String? photoUrl;

  AuthUserModel({
    required this.id,
    this.displayName,
    this.email,
    this.photoUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'displayName': displayName,
      'email': email,
      'photoUrl': photoUrl,
    };
  }
}
