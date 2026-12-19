import '../../../../../core/class/crud3.dart';
import '../../../../../links.dart';

class ChangePasswordData {
  Crud crud;
  ChangePasswordData(this.crud);
  postChangePAsswordData(
    String identifier,
    String password,
    String confirmPassword,
  ) async {
    print(identifier);
    print(password);
    var response = await crud.postData1(AppLink.changePassword, {
      "identifier": identifier,
      "password": password,
      "password_confirmation": confirmPassword,
    });
    return response.fold((l) => l, (r) => r);
  }
}
