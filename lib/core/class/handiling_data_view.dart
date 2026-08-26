import 'package:flutter/cupertino.dart';
import 'package:government_complaints/core/class/statuse_request.dart';

class HandilingDataView extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandilingDataView(
      {Key? key, required this.statusRequest, required this.widget})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? const Center(child: Text("loading"))
        : statusRequest == StatusRequest.offlineFailure
            ? const Center(child: Text("offline failure"))
            : statusRequest == StatusRequest.serverFailure
                ? const Center(child: Text("server failure"))
                : statusRequest == StatusRequest.failure
                    ? const Center(child: Text("no data"))
                    : widget;
  }
}
