import '../../../../../core/class/crud3.dart';
import '../../../../../links.dart';

class ForgetPasswordData {
  Crud crud;
  ForgetPasswordData(this.crud);
  postCheckEmailData(
    String identifier,
  ) async {
    print(identifier);
    var response = await crud.postData1(AppLink.checkEmail, {
      "identifier": identifier,
    });
    return response.fold((l) => l, (r) => r);
  }
}
