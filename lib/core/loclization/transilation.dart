import 'package:get/get.dart';

class MyTransilation extends Translations {
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    "ar": {
      //-------------------------------------login
      "LogIn": "تسجيل الدخول",
      "Enter your email with password.":
          "أدخل بريدك الإلكتروني مع كلمة المرور.",
      "Email address or phone Number": "البريد الإلكتروني أو رقم الهاتف",
      "password": "كلمة المرور",
      "Forget Password?          ": "نسيت كلمة المرور؟          ",
      "Login": "دخول",
      //-------------------------------------register
      "SignUp": "إنشاء حساب",
      "Enter your full name with email and chose a strong password":
          "أدخل اسمك الكامل وبريدك الإلكتروني واختر كلمة مرور قوية",
      "Enter your first name": "أدخل الاسم الأول",
      "Enter your last name": "أدخل الكنية (الاسم الأخير)",
      "First Name": "الاسم الأول",
      "Last Name": "الكنية",
      "Enter your National Number": "أدخل الرقم الوطني",
      "National Number": "الرقم الوطني",
      "Confirm Your Password": "تأكيد كلمة المرور",
      "Sign Up": "اشتراك",
      //-------------------------------success_register
      "welcome ": "أهلاً بك ",
      "     Next      ": "     التالي      ",
      //----------------------------------verify register
      "Pin Code": "رمز التحقق",
      "Enter the code that you received in your email.":
          "أدخل الرمز الذي استلمته عبر بريدك الإلكتروني.",
      "Enter Code": "أدخل الرمز",
      //----------------------------------forget password
      "Forgot password": "نسيت كلمة المرور",
      "Please Enter Tour Email Address To \n       Receive a Verification Code":
          "يرجى إدخال بريدك الإلكتروني \n       لاستلام رمز التحقق",
      "Enter your email address": "أدخل عنوان بريدك الإلكتروني",
      "Email address": "البريد الإلكتروني",
      "Eg nameEmail@emailkamu.com": "مثال: nameEmail@email.com",
      "Send": "إرسال",
      //------------------------------------new password
      "Creat New Password": "إنشاء كلمة مرور جديدة",
      "Your New Password Must Be Diffrent \n     From Previously Used Password.":
          "يجب أن تكون كلمة المرور الجديدة مختلفة \n     عن كلمة المرور السابقة.",
      "New Password": "كلمة المرور الجديدة",
      "Confirm Password": "تأكيد كلمة المرور",
      //-----------------------------------verify_reset_password
      "Verify Your Email": "تحقق من بريدك الإلكتروني",
      "Please Enter The Six Digit Code \n           Sent To Your Email.":
          "يرجى إدخال الرمز المكون من 6 أرقام \n           المرسل إلى بريدك الإلكتروني.",
      "Verify": "تحقق",
      //----------------------------------add_complaints
      "Save": "حفظ",
      "Designated Government Agency": "الجهة الحكومية المعنية",
      "Please select": "يرجى الاختيار",
      "Enter the problem type": "أدخل نوع المشكلة",
      "Please enter problem type": "يرجى إدخال نوع المشكلة",
      "problem type": "نوع المشكلة",
      "write here": "اكتب هنا",
      "Enter Location": "أدخل الموقع",
      "pleas Enter location": "يرجى إدخال الموقع",
      "location": "الموقع",
      "Enter the problem description": "أدخل وصف المشكلة",
      "Enter description pleas": "يرجى إدخال الوصف",
      "description": "الوصف",
      "Add image": "إضافة صورة",
      "image": "صورة",
      "Complaint Form'": "نموذج الشكوى",
      "complete this form": "أكمل هذا النموذج",
      "Next": "التالي",
      "Back": "رجوع",
      //-----------------------------------------show_complaints
      "My Complaints": "شكاويّ",
      "No new notifications": "لا توجد تنبيهات جديدة",
      "Complaint Details": "تفاصيل الشكوى",
      "Type": "النوع",
      "Location": "الموقع",
      "Description": "الوصف",
      "Attachments": "المرفقات",
      "No attachments": "لا توجد مرفقات",
      "Notes": "الملاحظات",
      "No notes yet": "لا توجد ملاحظات بعد",
      //-----------------------------------edite_complaints
      "Edite Complaint Form": "تعديل نموذج الشكوى",
      //---------------------home
      "Main list": "القائمة الرئيسية",
      "Profile": "الملف الشخصي",
      "Home": "الرئيسية",
      "Complaints": "الشكاوى",
      //-------------------------Home main
      "complaints": "الشكاوى",
      "Notification": "التنبيهات",
      "add complaints": "إضافة شكوى",
      //--------------------------------------notes page
      "Notes List": "قائمة الملاحظات",
      "No new notes": "لا توجد ملاحظات جديدة",
      //-------------------------------------notification page
      "Notifications": "الإشعارات",
      "Delete Notification": "حذف الإشعار",
      "Are you sure you want to delete this notification?":
          "هل أنت متأكد أنك تريد حذف هذا الإشعار؟",
      "Cancel": "إلغاء",
      "Delete": "حذف",
      //--------------------------------------add multi file widget
      "Add attachments (Images, PDF, ...)":
          "إضافة مرفقات (صور، ملفات PDF، ...)",
      "Add more": "إضافة المزيد",
      "This is a document file": "هذا ملف مستند",
      "File": "ملف",
      //-------------------------------------logo row widget
      "Syrian Arab Republic": "الجمهورية العربية السورية",
      //--------------------------------notification widget
      "No Title": "بدون عنوان",
      "No Body": "بدون محتوى",
      "Title": "العنوان",
      "Body": "المحتوى",
      "Data": "البيانات",
      //--------------------------------------status of complaints
      "new": "جديدة",
      "need_more_info": "تحتاج المزيد من المعلومات",
      "resubmitted": "معادة",
      "processingة": "قيد المعالجة",
      "resolved": "انتهت ",
      "rejected": "مرفوضة",
    },
    "en": {
      //-------------------------------------login
      "LogIn": "LogIn",
      "Enter your email with password.": "Enter your email with password.",
      "Email address or phone Number": "Email address or phone Number",
      "password": "password",
      "Forget Password?          ": "Forget Password?          ",
      "Login": "Login",
      //-------------------------------------register
      "SignUp": "SignUp",
      "Enter your full name with email and chose a strong password":
          "Enter your full name with email and chose a strong password",
      "Enter your first name": "Enter your first name",
      "Enter your last name": "Enter your last name",
      "First Name": "First Name",
      "Last Name": "Last Name",
      "Enter your National Number": "Enter your National Number",
      "National Number": "National Number",
      "Confirm Your Password": "Confirm Your Password",
      "Sign Up": "Sign Up",
      //-------------------------------success_register
      "welcome ": "welcome ",
      "     Next      ": "     Next      ",
      //----------------------------------verify register
      "Pin Code": "Pin Code",
      "Enter the code that you received in your email.":
          "Enter the code that you received in your email.",
      "Enter Code": "Enter Code",
      //----------------------------------forget password
      "Forgot password": "Forgot password",
      "Please Enter Tour Email Address To \n       Receive a Verification Code":
          "Please Enter Tour Email Address To \n       Receive a Verification Code",
      "Enter your email address": "Enter your email address",
      "Email address": "Email address",
      "Eg nameEmail@emailkamu.com": "Eg nameEmail@emailkamu.com",
      "Send": "Send",
      //------------------------------------new password
      "Creat New Password": "Creat New Password",
      "Your New Password Must Be Diffrent \n     From Previously Used Password.":
          "Your New Password Must Be Diffrent \n     From Previously Used Password.",
      "New Password": "New Password",
      "Confirm Password": "Confirm Password",
      //-----------------------------------verify_reset_password
      "Verify Your Email": "Verify Your Email",
      "Please Enter The Six Digit Code \n           Sent To Your Email.":
          "Please Enter The Six Digit Code \n           Sent To Your Email.",
      "Verify": "Verify",
      //----------------------------------add_complaints
      "Save": "Save",
      "Designated Government Agency": "Designated Government Agency",
      "Please select": "Please select",
      "Enter the problem type": "Enter the problem type",
      "Please enter problem type": "Please enter problem type",
      "problem type": "problem type",
      "write here": "write here",
      "Enter Location": "Enter Location",
      "pleas Enter location": "pleas Enter location",
      "location": "location",
      "Enter the problem description": "Enter the problem description",
      "Enter description pleas": "Enter description pleas",
      "description": "description",
      "Add image": "Add image",
      "image": "image",
      "Complaint Form'": "Complaint Form'",
      "complete this form": "complete this form",
      "Next": "Next",
      "Back": "Back",
      //-----------------------------------------show_complaints
      "My Complaints": "My Complaints",
      "No new notifications": "No new notifications",
      "Complaint Details": "Complaint Details",
      "Type": "Type",
      "Location": "Location",
      "Description": "Description",
      "Attachments": "Attachments",
      "No attachments": "No attachments",
      "Notes": "Notes",
      "No notes yet": "No notes yet",
      //-----------------------------------edite_complaints
      "Edite Complaint Form": "Edite Complaint Form",
      //---------------------home
      "Main list": "Main list",
      "Profile": "Profile",
      "Home": "Home",
      "Complaints": "Complaints",
      //-------------------------Home main
      "complaints": "complaints",
      "Notification": "Notification",
      "add complaints": "add complaints",
      //--------------------------------------notes page
      "Notes List": "Notes List",
      "No new notes": "No new notes",
      //-------------------------------------notification page
      "Notifications": "Notifications",
      "Delete Notification": "Delete Notification",
      "Are you sure you want to delete this notification?":
          "Are you sure you want to delete this notification?",
      "Cancel": "Cancel",
      "Delete": "Delete",
      //--------------------------------------add multi file widget
      "Add attachments (Images, PDF, ...)":
          "Add attachments (Images, PDF, ...)",
      "Add more": "Add more",
      "This is a document file": "This is a document file",
      "File": "location",
      //-------------------------------------logo row widget
      "Syrian Arab Republic": "Syrian Arab Republic",
      //--------------------------------notification widget
      "No Title": "No Title",
      "No Body": "No Body",
      "Title": "Title",
      "Body": "Body",
      "Data": "Data",
      //-----------------------------------------status of complaints
      "new": "new",
      "need_more_info": "need_more_info",
      "resubmitted": "resubmitted",
      "processingة": "processingة",
      "resolved": "resolved",
      "rejected": "rejected",
    },
  };
}
