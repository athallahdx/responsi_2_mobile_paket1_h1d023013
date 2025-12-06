class Register {
  User? user;
  String? token;

  Register({
    this.user,
    this.token,
  });

  factory Register.fromJson(Map<String, dynamic> obj) {
    return Register(
      user: obj['user'] != null ? User.fromJson(obj['user']) : null,
      token: obj['token'],
    );
  }
}

class User {
  int? id;
  String? name;
  String? email;

  User({this.id, this.name, this.email});

  factory User.fromJson(Map<String, dynamic> obj) {
    return User(
      id: obj['id'],
      name: obj['name'],
      email: obj['email'],
    );
  }
}