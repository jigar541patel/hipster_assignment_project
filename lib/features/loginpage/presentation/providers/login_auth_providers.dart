import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/model/login_response_model.dart';
import '../../domain/usecases/login_user.dart';

class LoginAuthProvider extends StateNotifier<AsyncValue<LoginResponseModel?>> {
  final LoginUser loginUser;

  LoginAuthProvider(this.loginUser) : super(const AsyncValue.data(null));

  Future<void> loginAuth(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final user = await loginUser(email, password);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
