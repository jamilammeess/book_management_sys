import '../../../../../../core/class/crud3.dart';
import '../../../../../../links.dart';

class NotificationData {
  Crud crud;

  NotificationData(this.crud);

  Future<dynamic> showNotifications() async {
    var response = await crud.getMethod(AppLink.notification);
    return response.fold((l) => l, (r) => r);
  }

  Future<dynamic> deleteNotifications(int notificationId) async {
    var response = await crud.deleteMethodById(
      AppLink.notification,
      notificationId,
    );

    return response.fold((l) => l, (r) => r);
  }

  // داخل كلاس NotificationData
  markAsReadNotify(int id) async {
    var response = await crud.postData(
      "http://localhost:8000/api/notifications/$id/read",
      {},
    );
    return response.fold((l) => l, (r) => r);
  }
}
