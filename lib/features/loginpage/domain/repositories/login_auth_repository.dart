
import '../../data/model/login_response_model.dart';

abstract class LoginAuthRepository {
  Future<LoginResponseModel?> loginApi(String emailID, String strPassword);
}
