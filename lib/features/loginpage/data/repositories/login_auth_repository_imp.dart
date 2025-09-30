
import '../../domain/repositories/login_auth_repository.dart';
import '../datasource/login_auth_data_source.dart';
import '../model/login_response_model.dart';

class LoginAuthRepositoryImpl implements LoginAuthRepository {
  final LoginAuthDataSource loginAuthDataSource;

  LoginAuthRepositoryImpl(this.loginAuthDataSource);

  @override
  Future<LoginResponseModel?> loginApi(String emailID, String password) async {
    final model = await loginAuthDataSource.loginApi(emailID, password);
    return model;
  }
}
