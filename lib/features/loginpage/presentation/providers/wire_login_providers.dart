import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hipster_assignment_project/features/loginpage/data/datasource/login_auth_data_source.dart';
import 'package:hipster_assignment_project/features/loginpage/data/model/login_response_model.dart';

import '../../../../services/dio_client.dart';
import '../../data/repositories/login_auth_repository_imp.dart';
import '../../domain/usecases/login_user.dart';
import 'login_auth_providers.dart';

final tokenProvider = StateProvider<String?>((ref) => null);

final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient(token: null);
});

final loginDataSource =
    Provider((ref) => LoginAuthDataSource(ref.read(dioClientProvider)));

final loginAuthRepositoryProvider =
    Provider((ref) => LoginAuthRepositoryImpl(ref.read(loginDataSource)));

final loginUseCaseProvider =
    Provider((ref) => LoginUser(ref.read(loginAuthRepositoryProvider)));

final authNotifierProvider =
    StateNotifierProvider<LoginAuthProvider, AsyncValue<LoginResponseModel?>>(
        (ref) => LoginAuthProvider(ref.read(loginUseCaseProvider)));
