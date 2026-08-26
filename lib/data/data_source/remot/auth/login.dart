import '../../../../core/class/crud3.dart';
import '../../../../links.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postLoginData(String identifier, String password , String fcmToken) async {
    print(identifier);
    print(password);
    var response = await crud.postData1(AppLink.login, {
      "identifier": identifier,
      "password": password,
      "fcm_token" : fcmToken
    });
    return response.fold((l) => l, (r) => r);
  }
}
