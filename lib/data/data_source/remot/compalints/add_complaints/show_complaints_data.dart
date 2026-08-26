import '../../../../../../core/class/crud3.dart';
import '../../../../../../links.dart';

class ShowComplaintsData {
  Crud crud;

  ShowComplaintsData(this.crud);

  /// جلب الشكاوى الخاصة بمواطن محدد
  Future<dynamic> showComplaints(int citizenId) async {
    print(citizenId);
    // الرابط مع citizenId كـ query parameter
    print("Fetching complaints for citizenId: $citizenId");

    var response = await crud.getMethodByIdInt(
      AppLink.showComplaints,
      citizenId,
    );
    // إرجاع النتيجة بعد التعامل مع Either
    return response.fold((l) => l, (r) => r);
  }
}
