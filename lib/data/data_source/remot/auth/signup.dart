import '../../../../core/class/crud3.dart';
import '../../../../links.dart';

class SignUpData {
  Crud crud;
  SignUpData(this.crud);
  postSignUpData(
    String fName,
    lName,
    String identifier,
    String nationalNumber,
    String password,
    String passwordConfirmation,
    String fcmToken,
  ) async {
    print(identifier);
    print(password);
    var response = await crud.postData1(AppLink.register, {
      "f_name": fName,
      "l_name": lName,
      "identifier": identifier,
      "national_number": nationalNumber,
      "password": password,
      "password_confirmation": password,
      "fcm_token": fcmToken,
    });
    return response.fold((l) => l, (r) => r);
  }
}
