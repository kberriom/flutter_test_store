abstract class MockLoginService {
  int currentUser();
}

class LoginServiceImpl implements MockLoginService {
  @override
  int currentUser() {
    return const int.fromEnvironment("ENV_MOCK_USER", defaultValue: 5);
  }
}
