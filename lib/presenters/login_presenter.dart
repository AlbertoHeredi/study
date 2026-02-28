import '../repositories/login_repository.dart';
import 'login_view_contract.dart';

class LoginPresenter {
  final LoginViewContract view;
  final LoginRepository repository;

  LoginPresenter(this.view, this.repository);

  Future<void> login(String username, String password) async {
    view.showLoading();
    final success = await repository.login(username, password);
    if (success) {
      view.showSuccess();
    } else {
      view.showError("Usuario o contraseña incorrectos");
    }
  }
}
