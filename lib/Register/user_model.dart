class User {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? gender;
  final String? country;

  User({
     this.firstName,
     this.lastName,
     this.email,
     this.password,
     this.confirmPassword,
    this.gender,
    this.country,
  });

  Map<String, dynamic> toJson() {
    return {
      "first_name": firstName,
      "last_name": lastName,
      "email": email,
      "password": password,
      "confirm_password": confirmPassword,
      "gender": gender,
      "country": country,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstName: json["first_name"] ?? "",
      lastName: json["last_name"] ?? "",
      email: json["email"] ?? "",
      password: json["password"] ?? "",
      confirmPassword: json["confirm_password"] ?? "",
      gender: json["gender"],
      country: json["country"],
    );
  }
}
