import 'package:get/get.dart';

ValidInput(String val, int min, int max, String type) {
  if (type == "email") {
    if (!GetUtils.isEmail(val)) {
      return "not valid input";
    }
  }
  if (type == "phone") {
    if (!GetUtils.isPhoneNumber(val)) {
      return "not valid input";
    }
  }
  if (type == "username") {
    if (!GetUtils.isUsername(val)) {
      return "not valid input";
    }
  }
  if (type == "national_number") {
    if (!GetUtils.isUsername(val)) {
      return "not valid input";
    }
  }
  if (type == "password") {
    if (!GetUtils.isUsername(val)) {
      return "not valid input";
    }
  }
  if (val.length < min) {
    return "cannot be less than $min";
  }
  if (val.length > max) {
    return "cannot be more than $max";
  }
  if (val.isEmpty) {
    return "cannot be Empty";
  }
}
