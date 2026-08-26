import '../../../../../../core/class/crud3.dart';
import '../../../../../../links.dart';

class NotesData {
  Crud crud;

  NotesData(this.crud);

  /// جلب الشكاوى الخاصة بمواطن محدد
  Future<dynamic> showAllNotes(String citizenId) async {
    print(citizenId);
    // الرابط مع citizenId كـ query parameter
    print("Fetching complaints for citizenId: $citizenId");

    var response = await crud.getMethodById(AppLink.notes, citizenId);
    // إرجاع النتيجة بعد التعامل مع Either
    return response.fold((l) => l, (r) => r);
  }
}
