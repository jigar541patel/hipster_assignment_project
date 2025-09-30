import '../../../../services/api_constants.dart';
import '../../../../services/dio_client.dart';
import '../../../../shared/utils/app_utility.dart';
import '../model/login_response_model.dart';

class LoginAuthDataSource {
  final DioClient dio;

  LoginAuthDataSource(this.dio);

  Future<LoginResponseModel> loginApi(String email, String password) async {
    return safeApiCall(() async {
      final response = await dio.post(
        ApiConstants.endpoint.login,
        data: {
          'email': email,
          'password': password,
        },
      );
      return LoginResponseModel.fromJson(response.data);
    });
  }
}
