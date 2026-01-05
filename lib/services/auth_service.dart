class AuthApiService {
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email.contains('@') && password.length >= 6) {
      return true;
    }
    return false;
  }
}
