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
      "Test mode": "الوضع التجريبي",
      "Request added locally only. No server request was sent.":
          "تمت إضافة الطلب محلياً فقط. لم يتم إرسال أي طلب إلى الخادم.",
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
      //---------------------home
      "Main list": "القائمة الرئيسية",
      "Profile": "الملف الشخصي",
      "Home": "الرئيسية",
      //-------------------------Home main
      //-------------------------------------notification page
      "Notifications": "الإشعارات",
      "Cancel": "إلغاء",
      "Delete": "حذف",
      "Library": "المكتبة",
      "Discover books, request borrowing, and follow your return dates in one place.":
          "اكتشف الكتب واطلب الاستعارة وتابع مواعيد الإرجاع من مكان واحد.",
      "Welcome to your library": "مرحباً بك في مكتبتك",
      "Search title or author": "ابحث بالعنوان أو اسم المؤلف",
      "Browse": "تصفح",
      "Browse by category": "تصفح حسب التصنيف",
      "Literature": "أدب",
      "Science": "علوم",
      "History": "تاريخ",
      "Technology": "تقنية",
      "Self development": "تطوير الذات",
      "Children": "أطفال",
      "Available books": "الكتب المتاحة",
      "View all": "عرض الكل",
      "No books loaded": "لم يتم تحميل الكتب",
      "Browse will show available titles when the catalog is connected.":
          "سيعرض التصفح العناوين المتاحة عند ربط دليل الكتب.",
      "Browse books": "تصفح الكتب",
      "Search title, author, or category": "ابحث بالعنوان أو المؤلف أو التصنيف",
      "All": "الكل",
      "No books available yet": "لا توجد كتب متاحة حالياً",
      "Available books will appear here after the catalog is connected.":
          "ستظهر الكتب المتاحة هنا بعد ربط دليل الكتب.",
      "Notifications": "الإشعارات",
      "Profile": "الملف الشخصي",
      "Home": "الرئيسية",
      "My requests": "طلباتي",
      "Favorites": "المفضلة",
      "No favorite books": "لا توجد كتب مفضلة",
      "Books you mark as favorites will appear here after the catalog is loaded.":
          "ستظهر الكتب التي تضيفها إلى المفضلة بعد تحميل الدليل.",
      "Book": "كتاب",
      "Remove": "إزالة",
      "Book details": "تفاصيل الكتاب",
      "Book details unavailable": "تفاصيل الكتاب غير متاحة",
      "Select an available book from the catalog after the books API is connected.":
          "اختر كتاباً متاحاً من الدليل بعد ربط واجهة الكتب.",
      "available": "متاح",
      "Description": "الوصف",
      "Request borrowing": "طلب الاستعارة",
      "Borrowing request": "طلب استعارة",
      "Return date": "تاريخ الإرجاع",
      "Select return date": "اختر تاريخ الإرجاع",
      "Required location": "الموقع المطلوب",
      "Required": "مطلوب",
      "Payment information": "معلومات الدفع",
      "Payment method": "طريقة الدفع",
      "Payment reference (optional)": "مرجع الدفع (اختياري)",
      "Cash": "نقداً",
      "Bank transfer": "تحويل بنكي",
      "Payment on receipt": "الدفع عند الاستلام",
      "Submit borrowing request": "إرسال طلب الاستعارة",
      "Review request": "مراجعة الطلب",
      "Confirm": "تأكيد",
      "No copies are currently available.": "لا توجد نسخ متاحة حالياً.",
      "Return date required": "تاريخ الإرجاع مطلوب",
      "Please select a separate return date.": "يرجى اختيار تاريخ إرجاع منفصل.",
      "Not submitted": "لم يتم الإرسال",
      "The backend is not connected. No request was sent.":
          "الخادم غير متصل. لم يتم إرسال أي طلب.",
      "Active requests": "الطلبات النشطة",
      "No active requests": "لا توجد طلبات نشطة",
      "Your borrowing requests and their status will appear here.":
          "ستظهر طلبات الاستعارة وحالاتها هنا.",
      "Borrowing history": "سجل الاستعارة",
      "No borrowing history": "لا يوجد سجل استعارة",
      "Completed and returned borrowing records will appear here.":
          "ستظهر السجلات المكتملة والكتب المرجعة هنا.",
      "No notifications": "لا توجد إشعارات",
      "Request updates and return-date reminders will appear here.":
          "ستظهر تحديثات الطلبات وتذكيرات موعد الإرجاع هنا.",
      "Borrower account": "حساب المستعير",
      "Manage your library account": "إدارة حسابك في المكتبة",
      "Language": "اللغة",
      "Arabic": "العربية",
      "English": "الإنجليزية",
      "Theme": "المظهر",
      "Dark mode": "الوضع الداكن",
      "Light mode": "الوضع الفاتح",
      "Account security": "أمان الحساب",
      "Password and account settings": "إعدادات كلمة المرور والحساب",
      "Account settings": "إعدادات الحساب",
      "This screen will be connected to the existing account API.":
          "سيتم ربط هذه الشاشة بواجهة حساب المستخدم الموجودة.",
      "Borrower Login": "تسجيل دخول المستعير",
      "Create borrower account": "إنشاء حساب مستعير",
      "No titles match the selected search or category.":
          "لا توجد عناوين تطابق البحث أو التصنيف المحدد.",
      "Borrowed": "تمت الاستعارة",
      "Returned": "تمت الإعادة",
      "Email": "البريد الإلكتروني",
      "Phone": "رقم الهاتف",
      "National Number": "الرقم الوطني",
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
      "Test mode": "Test mode",
      "Request added locally only. No server request was sent.":
          "Request added locally only. No server request was sent.",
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
      //---------------------home
      "Main list": "Main list",
      "Profile": "Profile",
      "Home": "Home",
      //-------------------------Home main
      //-------------------------------------notification page
      "Notifications": "Notifications",
      "Cancel": "Cancel",
      "Delete": "Delete",
      "Library": "Library",
      "Discover books, request borrowing, and follow your return dates in one place.":
          "Discover books, request borrowing, and follow your return dates in one place.",
      "Welcome to your library": "Welcome to your library",
      "Search title or author": "Search title or author",
      "Browse": "Browse",
      "Browse by category": "Browse by category",
      "Literature": "Literature",
      "Science": "Science",
      "History": "History",
      "Technology": "Technology",
      "Self development": "Self development",
      "Children": "Children",
      "Available books": "Available books",
      "View all": "View all",
      "No books loaded": "No books loaded",
      "Browse will show available titles when the catalog is connected.":
          "Browse will show available titles when the catalog is connected.",
      "Browse books": "Browse books",
      "Search title, author, or category": "Search title, author, or category",
      "All": "All",
      "No books available yet": "No books available yet",
      "Available books will appear here after the catalog is connected.":
          "Available books will appear here after the catalog is connected.",
      "Notifications": "Notifications",
      "Profile": "Profile",
      "Home": "Home",
      "My requests": "My requests",
      "Favorites": "Favorites",
      "No favorite books": "No favorite books",
      "Books you mark as favorites will appear here after the catalog is loaded.":
          "Books you mark as favorites will appear here after the catalog is loaded.",
      "Book": "Book",
      "Remove": "Remove",
      "Book details": "Book details",
      "Book details unavailable": "Book details unavailable",
      "Select an available book from the catalog after the books API is connected.":
          "Select an available book from the catalog after the books API is connected.",
      "available": "available",
      "Description": "Description",
      "Request borrowing": "Request borrowing",
      "Borrowing request": "Borrowing request",
      "Return date": "Return date",
      "Select return date": "Select return date",
      "Required location": "Required location",
      "Required": "Required",
      "Payment information": "Payment information",
      "Payment method": "Payment method",
      "Payment reference (optional)": "Payment reference (optional)",
      "Cash": "Cash",
      "Bank transfer": "Bank transfer",
      "Payment on receipt": "Payment on receipt",
      "Submit borrowing request": "Submit borrowing request",
      "Review request": "Review request",
      "Confirm": "Confirm",
      "No copies are currently available.":
          "No copies are currently available.",
      "Return date required": "Return date required",
      "Please select a separate return date.":
          "Please select a separate return date.",
      "Not submitted": "Not submitted",
      "The backend is not connected. No request was sent.":
          "The backend is not connected. No request was sent.",
      "Active requests": "Active requests",
      "No active requests": "No active requests",
      "Your borrowing requests and their status will appear here.":
          "Your borrowing requests and their status will appear here.",
      "Borrowing history": "Borrowing history",
      "No borrowing history": "No borrowing history",
      "Completed and returned borrowing records will appear here.":
          "Completed and returned borrowing records will appear here.",
      "No notifications": "No notifications",
      "Request updates and return-date reminders will appear here.":
          "Request updates and return-date reminders will appear here.",
      "Borrower account": "Borrower account",
      "Manage your library account": "Manage your library account",
      "Language": "Language",
      "Arabic": "Arabic",
      "English": "English",
      "Theme": "Theme",
      "Dark mode": "Dark mode",
      "Light mode": "Light mode",
      "Account security": "Account security",
      "Password and account settings": "Password and account settings",
      "Account settings": "Account settings",
      "This screen will be connected to the existing account API.":
          "This screen will be connected to the existing account API.",
      "Borrower Login": "Borrower Login",
      "Create borrower account": "Create borrower account",
      "No titles match the selected search or category.":
          "No titles match the selected search or category.",
      "Borrowed": "Borrowed",
      "Returned": "Returned",
      "Email": "Email",
      "Phone": "Phone",
      "National Number": "National Number",
    },
  };
}
