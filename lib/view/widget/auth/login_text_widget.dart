import 'package:flutter/cupertino.dart';

import '../../../core/constant/library_theme.dart';

class LoginTextWidget extends StatelessWidget {
  final String text;
  const LoginTextWidget({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: LibraryTheme.muted,
        ),
      ),
    );
  }
}
