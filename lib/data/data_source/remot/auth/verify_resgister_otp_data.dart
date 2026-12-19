import 'package:government_complaints/links.dart';

import '../../../../core/class/crud3.dart';

class verifyRegisterData {
  Crud crud;
  verifyRegisterData(this.crud);
  posVerifytData(String email, String pin) async {
    print("iam in postVerifyData");
    print(email);
    print(pin);
    var response = await crud.postData1(AppLink.veryfiCodeSignup, {
      "identifier": email,
      "otp": pin,
    });
    return response.fold((l) => l, (r) => r);
  }
}
