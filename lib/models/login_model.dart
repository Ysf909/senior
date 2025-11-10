
class LoginModel {
  final String email;
  final String password;
  const LoginModel({this.email = '', this.password = ''});
  LoginModel copyWith({String? email, String? password}) =>
    LoginModel(email: email ?? this.email, password: password ?? this.password);
}
