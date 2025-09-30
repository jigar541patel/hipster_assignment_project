
import '../../data/model/login_response_model.dart';
import '../repositories/login_auth_repository.dart';

class LoginUser {
  final LoginAuthRepository repository;

  LoginUser(this.repository);

  Future<LoginResponseModel?> call(String email, String password) {
    return repository.loginApi(email, password);
  }
}
