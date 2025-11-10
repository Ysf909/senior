
class SignupModel {
  final String email;
  final String password;
  final String confirm;
  const SignupModel({this.email = '', this.password = '', this.confirm = ''});
  SignupModel copyWith({String? email, String? password, String? confirm}) =>
    SignupModel(email: email ?? this.email, password: password ?? this.password, confirm: confirm ?? this.confirm);
}
