class UUser {
  //firebaseAuth has also user class so to prevent conflict our custom class is named UUser
  UUser({
    required this.userName,
    required this.userEmail,
    required this.userPassword,
    required this.createdAt,
  });

  String userName;
  String userEmail;
  String userPassword;
  DateTime createdAt;

  factory UUser.fromJson(Map<String, dynamic> json) => UUser(
    userName: json["userName"],
    userEmail: json["userEmail"],
    userPassword: json["userPassword"],
    createdAt: DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toJson() => {
    "userName": userName,
    "userEmail": userEmail,
    "createdAt": createdAt.toIso8601String(),
  };
}
