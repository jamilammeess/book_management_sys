import 'dart:io';

import '../../../../../core/class/crud3.dart';
import '../../../../../links.dart';

class AddComplaintsData {
  Crud crud;

  AddComplaintsData(this.crud);

  addComplaintsData(
    int citizenId,
    String governmentId,
    String type,
    String location,
    String description,
    List<File> files, // قائمة الملفات
  ) async {
    print(citizenId);
    print(governmentId);
    print(type);
    print(location);
    print(description);
    print(files);
    var response = await crud.postDataMultipart(
      linkurl: AppLink.addComplaints,
      data: {
        "citizen_id": citizenId.toString(),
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
