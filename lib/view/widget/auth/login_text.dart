import 'package:flutter/cupertino.dart';

class LoginLabelText extends StatelessWidget {
  final String text;
  final Color color;
  const LoginLabelText({Key? key, required this.text, required this.color})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 15, top: 30),
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 32,
            color: color,
          ),
        ),
      ),
    );
  }
}
