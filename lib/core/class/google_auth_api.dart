//
//
// class GoogleAuthApi {
//   static final googleSignIn =
//       GoogleSignIn(scopes: ['https://mail.google.com/']);
//
//   static final MyServices services = Get.find();
//
//   static Future<GoogleSignInAccount?> signIn() async {
//     // if (await googleSignIn.isSignedIn()) {
//     //   return googleSignIn.currentUser;
//     // }
//     final user = await googleSignIn.signIn();
//     final auth = await user!.authentication;
//
//     services.sharedprefranec.setString('admin_name', user.displayName!);
//     services.sharedprefranec.setString('admin_email', user.email);
//     services.sharedprefranec.setString('admin_token', auth.accessToken!);
//     services.sharedprefranec.setString('admin_photo', user.photoUrl.toString());
//
//     log("sign in successfully!!!");
//   }
//
//   static Future signOut() {
//     services.sharedprefranec.setString('admin_email', '');
//     services.sharedprefranec.setString('admin_token', '');
//     services.sharedprefranec.setString('admin_name', '');
//     services.sharedprefranec.setString('admin_photo', '');
//     return googleSignIn.signOut();
//   }
// }
