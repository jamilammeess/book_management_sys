import 'dart:io';

import '../../../../../core/class/crud3.dart';
import '../../../../../links.dart';

class EditComplaintsData {
  Crud crud;

  EditComplaintsData(this.crud);

  editComplaintsData(
    int complaintsId,
    String governmentId,
    String type,
    String location,
    String description,
    List<File> files, // قائمة الملفات
  ) async {
    print(complaintsId);
    print(governmentId);
    print(type);
    print(location);
    print(description);
    print(files);
    var response = await crud.postDataMultipart(
      linkurl: AppLink.editComplaints,
      data: {
        "complaint_Id": complaintsId.toString(),
        "department_id": governmentId,
        "type": type,
        "location": location,
        "description": description,
      },
      images: files,
    );

    return response.fold((l) => l, (r) => r);
  }
}
