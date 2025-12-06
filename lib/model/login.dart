class Login {
  String? token;
  int? userID;
  String? userEmail;
  String? userName;

  Login({
    this.token,
    this.userID, 
    this.userEmail,
    this.userName
  });
  
  factory Login.fromJson(Map<String, dynamic> obj) {
    return Login(
      token: obj['token'],
      userID: obj['user']['id'],
      userEmail: obj['user']['email'],
      userName: obj['user']['name'],
    );
  }
}