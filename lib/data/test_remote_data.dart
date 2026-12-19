import 'data_model/book.dart';

// ignore: constant_identifier_names
const bool USE_TEST_REMOTE_DATA = true;

class TestRemoteData {
  static const Map<String, String> borrowerProfile = {
    'id': 'borrower-001',
    'name_ar': ' جميل عبدالله عميص',
    'name_en': 'jameel abdullah amays',
    'email': 'jamillameess@gmail.com',
    'phone': '+963982147864',
    'national_number': '9012001957',
  };

  static const List<String> categoriesAr = [
    'الروايات والأدب',
    'البرمجة والتكنولوجيا',
    'العلوم',
    'التاريخ',
    'تنمية بشرية',
    'الإدارة والأعمال',
    'الفلسفة',
    'الأطفال',
  ];

  static const List<String> categoriesEn = [
    'Literature',
    'Technology',
    'Science',
    'History',
    'Self development',
    'Business',
    'Philosophy',
    'Children',
  ];

  static const List<String> favoriteIds = [
    'book-001',
    'book-004',
    'book-009',
    'book-016',
  ];

  static const List<Book> books = [
    Book(
      id: 'book-001',
      titleAr: 'مئة عام من العزلة',
      titleEn: 'One Hundred Years of Solitude',
      author: 'Gabriel Garcia Marquez',
      categoryAr: 'الروايات والأدب',
      categoryEn: 'Literature',
      descriptionAr:
          'رواية ملحمية تجمع بين الخيال والواقع وتحكي تاريخ عائلة بوينديا عبر أجيال متعددة.',
      descriptionEn:
          'A landmark novel blending magical realism and family history across several generations.',
      totalQuantity: 8,
      availableQuantity: 5,
      price: 25,
    ),
    Book(
      id: 'book-002',
      titleAr: 'الخيميائي',
      titleEn: 'The Alchemist',
      author: 'Paulo Coelho',
      categoryAr: 'الروايات والأدب',
      categoryEn: 'Literature',
      descriptionAr: 'رحلة رمزية نحو تحقيق الحلم واكتشاف المعنى الشخصي للحياة.',
      descriptionEn:
          'A symbolic journey about following dreams and discovering personal purpose.',
      totalQuantity: 10,
      availableQuantity: 7,
      price: 18,
    ),
    Book(
      id: 'book-003',
      titleAr: '1984',
      titleEn: '1984',
      author: 'George Orwell',
      categoryAr: 'الروايات والأدب',
      categoryEn: 'Literature',
      descriptionAr:
          'رواية ديستوبيّة تكشف مخاطر الرقابة والسيطرة المطلقة على الفرد والمجتمع.',
      descriptionEn:
          'A dystopian novel exploring surveillance, propaganda, and total social control.',
      totalQuantity: 6,
      availableQuantity: 2,
      price: 22,
    ),
    Book(
      id: 'book-004',
      titleAr: 'فن البرمجة بلغة دارت',
      titleEn: 'Programming with Dart',
      author: 'L. D. R. Authors',
      categoryAr: 'البرمجة والتكنولوجيا',
      categoryEn: 'Technology',
      descriptionAr:
          'مرجع عملي لبناء تطبيقات حديثة باستخدام لغة دارت وأدواتها الأساسية.',
      descriptionEn:
          'A practical guide for modern applications using Dart and its core tools.',
      totalQuantity: 7,
      availableQuantity: 4,
      price: 35,
    ),
    Book(
      id: 'book-005',
      titleAr: 'تعلم فلاتر',
      titleEn: 'Learning Flutter',
      author: 'Marco Napoli',
      categoryAr: 'البرمجة والتكنولوجيا',
      categoryEn: 'Technology',
      descriptionAr:
          'تطبيقات فلاتر متعددة المنصات مع أمثلة واضحة حول الواجهات والحالة والتكامل.',
      descriptionEn:
          'A hands-on guide to cross-platform Flutter UI, state, and integration.',
      totalQuantity: 9,
      availableQuantity: 6,
      price: 40,
    ),
    Book(
      id: 'book-006',
      titleAr: 'أنماط البرمجة',
      titleEn: 'Design Patterns',
      author: 'Erich Gamma et al.',
      categoryAr: 'البرمجة والتكنولوجيا',
      categoryEn: 'Technology',
      descriptionAr:
          'دليل لأنماط تصميم البرمجيات الشائعة وحالات استخدامها في المشاريع الواقعية.',
      descriptionEn:
          'A classic reference to reusable software design patterns and practical use cases.',
      totalQuantity: 5,
      availableQuantity: 1,
      price: 45,
    ),
    Book(
      id: 'book-007',
      titleAr: 'تاريخ موجز للزمن',
      titleEn: 'A Brief History of Time',
      author: 'Stephen Hawking',
      categoryAr: 'العلوم',
      categoryEn: 'Science',
      descriptionAr:
          'رحلة مبسطة في الكون والثقوب السوداء والزمان والفيزياء الحديثة.',
      descriptionEn:
          'An accessible journey through cosmology, black holes, and the nature of time.',
      totalQuantity: 8,
      availableQuantity: 5,
      price: 32,
    ),
    Book(
      id: 'book-008',
      titleAr: 'الجين الأناني',
      titleEn: 'The Selfish Gene',
      author: 'Richard Dawkins',
      categoryAr: 'العلوم',
      categoryEn: 'Science',
      descriptionAr:
          'عرض لمفهوم الانتقاء الجيني وتأثيره في تطور السلوك والكائنات الحية.',
      descriptionEn:
          'An influential explanation of evolution from the perspective of genetic selection.',
      totalQuantity: 6,
      availableQuantity: 3,
      price: 30,
    ),
    Book(
      id: 'book-009',
      titleAr: 'الكون في قشرة جوز',
      titleEn: 'The Universe in a Nutshell',
      author: 'Stephen Hawking',
      categoryAr: 'العلوم',
      categoryEn: 'Science',
      descriptionAr: 'شرح بصري مبسّط لأحدث الأفكار في الفيزياء والكوزمولوجيا.',
      descriptionEn:
          'A visual exploration of modern physics and the structure of the universe.',
      totalQuantity: 4,
      availableQuantity: 0,
      price: 28,
    ),
    Book(
      id: 'book-010',
      titleAr: 'سقوط الأندلس',
      titleEn: 'The Fall of Al-Andalus',
      author: 'Ihsan Abbas',
      categoryAr: 'التاريخ',
      categoryEn: 'History',
      descriptionAr:
          'قراءة تاريخية لأحداث الأندلس الأخيرة وتحولات العصر الإسلامي فيها.',
      descriptionEn:
          'A historical study of Al-Andalus and the transformations of its final era.',
      totalQuantity: 5,
      availableQuantity: 3,
      price: 27,
    ),
    Book(
      id: 'book-011',
      titleAr: 'مختصر تاريخ العالم',
      titleEn: 'A Short History of the World',
      author: 'H. G. Wells',
      categoryAr: 'التاريخ',
      categoryEn: 'History',
      descriptionAr: 'نظرة شاملة ومبسطة لمسار الحضارات والإنسان عبر العصور.',
      descriptionEn:
          'A broad and readable overview of human civilization through the ages.',
      totalQuantity: 7,
      availableQuantity: 5,
      price: 24,
    ),
    Book(
      id: 'book-012',
      titleAr: 'حضارة العرب',
      titleEn: 'The Arab Civilization',
      author: 'Gustave Le Bon',
      categoryAr: 'التاريخ',
      categoryEn: 'History',
      descriptionAr:
          'تحليل تاريخي لإسهامات الحضارة العربية في العلم والفكر والفنون.',
      descriptionEn:
          'A historical analysis of Arab civilization in science, thought, and arts.',
      totalQuantity: 6,
      availableQuantity: 2,
      price: 26,
    ),
    Book(
      id: 'book-013',
      titleAr: 'العادات الذرية',
      titleEn: 'Atomic Habits',
      author: 'James Clear',
      categoryAr: 'تنمية بشرية',
      categoryEn: 'Self development',
      descriptionAr:
          'منهج عملي لتكوين عادات صغيرة قابلة للاستمرار تؤدي إلى نتائج كبيرة.',
      descriptionEn:
          'A practical framework for building small habits that create lasting results.',
      totalQuantity: 12,
      availableQuantity: 8,
      price: 20,
    ),
    Book(
      id: 'book-014',
      titleAr: 'قوة الآن',
      titleEn: 'The Power of Now',
      author: 'Eckhart Tolle',
      categoryAr: 'تنمية بشرية',
      categoryEn: 'Self development',
      descriptionAr:
          'دليل للتخلص من القلق عبر التركيز على اللحظة الحاضرة والوعي الذاتي.',
      descriptionEn:
          'A guide to presence and awareness as a path to a calmer inner life.',
      totalQuantity: 8,
      availableQuantity: 4,
      price: 19,
    ),
    Book(
      id: 'book-015',
      titleAr: 'فكر وأثري',
      titleEn: 'Think and Grow Rich',
      author: 'Napoleon Hill',
      categoryAr: 'تنمية بشرية',
      categoryEn: 'Self development',
      descriptionAr:
          'مبادئ تطوير الشخصية والنجاح الذاتي المعتمد على الأهداف والإصرار.',
      descriptionEn:
          'A classic work on goals, persistence, and personal achievement principles.',
      totalQuantity: 9,
      availableQuantity: 6,
      price: 21,
    ),
    Book(
      id: 'book-016',
      titleAr: 'السبعة عادات للأشخاص الأكثر فعالية',
      titleEn: 'The 7 Habits of Highly Effective People',
      author: 'Stephen Covey',
      categoryAr: 'الإدارة والأعمال',
      categoryEn: 'Business',
      descriptionAr:
          'مبادئ شخصية ومهنية لبناء الفاعلية والقيادة الناجحة والعمل المتوازن.',
      descriptionEn:
          'A principle-centered guide to personal effectiveness and leadership.',
      totalQuantity: 10,
      availableQuantity: 7,
      price: 29,
    ),
    Book(
      id: 'book-017',
      titleAr: 'الأعمال الصغيرة الناجحة',
      titleEn: 'The Lean Startup',
      author: 'Eric Ries',
      categoryAr: 'الإدارة والأعمال',
      categoryEn: 'Business',
      descriptionAr:
          'منهج تجريبي لبناء المشاريع وتطويرها بسرعة وقياس الأفكار ببيانات حقيقية.',
      descriptionEn:
          'A systematic method for validating ideas and building adaptable startups.',
      totalQuantity: 7,
      availableQuantity: 4,
      price: 31,
    ),
    Book(
      id: 'book-018',
      titleAr: 'ابدأ بالأهم',
      titleEn: 'Rework',
      author: 'Jason Fried and David Heinemeier Hansson',
      categoryAr: 'الإدارة والأعمال',
      categoryEn: 'Business',
      descriptionAr:
          'أفكار عملية ومباشرة لإدارة العمل والشركات الصغيرة بكفاءة وبساطة.',
      descriptionEn:
          'Straightforward ideas for simpler, more focused business management.',
      totalQuantity: 5,
      availableQuantity: 3,
      price: 23,
    ),
    Book(
      id: 'book-019',
      titleAr: 'العين الثانية',
      titleEn: 'Meditations',
      author: 'Marcus Aurelius',
      categoryAr: 'الفلسفة',
      categoryEn: 'Philosophy',
      descriptionAr:
          'تأملات رواقية في السيطرة على الذات والفضيلة والسلوك الإنساني.',
      descriptionEn:
          'Stoic reflections on discipline, virtue, and responding to life.',
      totalQuantity: 6,
      availableQuantity: 4,
      price: 17,
    ),
    Book(
      id: 'book-020',
      titleAr: 'العالم كما أراه',
      titleEn: 'The World As I See It',
      author: 'Albert Einstein',
      categoryAr: 'الفلسفة',
      categoryEn: 'Philosophy',
      descriptionAr:
          'مقالات وآراء في العلم والحياة والسلم وحرية التفكير والإنسانية.',
      descriptionEn:
          'Essays about science, humanity, peace, and intellectual freedom.',
      totalQuantity: 5,
      availableQuantity: 2,
      price: 20,
    ),
    Book(
      id: 'book-021',
      titleAr: 'الطريق إلى الحرية',
      titleEn: 'The Republic',
      author: 'Plato',
      categoryAr: 'الفلسفة',
      categoryEn: 'Philosophy',
      descriptionAr:
          'حوار فلسفي قديم حول العدالة والحكومة والمعرفة والحياة الصالحة.',
      descriptionEn:
          'A foundational dialogue on justice, government, knowledge, and the good life.',
      totalQuantity: 4,
      availableQuantity: 1,
      price: 33,
    ),
    Book(
      id: 'book-022',
      titleAr: 'الأمير الصغير',
      titleEn: 'The Little Prince',
      author: 'Antoine de Saint-Exupery',
      categoryAr: 'الأطفال',
      categoryEn: 'Children',
      descriptionAr:
          'قصة شاعرية عن الصداقة والبراءة وأهمية النظر إلى ما وراء الظواهر.',
      descriptionEn:
          'A poetic story about friendship, innocence, and seeing beyond appearances.',
      totalQuantity: 14,
      availableQuantity: 10,
      price: 15,
    ),
    Book(
      id: 'book-023',
      titleAr: 'مغامرات أليس',
      titleEn: 'Alice Adventures',
      author: 'Lewis Carroll',
      categoryAr: 'الأطفال',
      categoryEn: 'Children',
      descriptionAr:
          'مغامرة خيالية مليئة بالألغاز والشخصيات المدهشة في عالم بلا حدود.',
      descriptionEn:
          'A whimsical adventure filled with puzzles and imaginative characters.',
      totalQuantity: 9,
      availableQuantity: 6,
      price: 16,
    ),
    Book(
      id: 'book-024',
      titleAr: 'مملكة الوحوش الصغيرة',
      titleEn: 'Where the Wild Things Are',
      author: 'Maurice Sendak',
      categoryAr: 'الأطفال',
      categoryEn: 'Children',
      descriptionAr:
          'رحلة خيالية للأطفال عن الخوف والاندفاع والعودة إلى الدفء والأمان.',
      descriptionEn:
          'A beloved picture-book journey about imagination, emotion, and returning home.',
      totalQuantity: 11,
      availableQuantity: 9,
      price: 14,
    ),
  ];

  static const List<Map<String, dynamic>> activeRequests = [
    {
      'id': 'REQ-2026-1001',
      'status': 'قيد التحضير',
      'created_at': '2026-12-02',
      'location': 'دمشق - المكتبة الرئيسية',
      'payment_method': 'نقداً',
      'payment_reference': 'CASH-1001',
      'total': 45.0,
      'items': [
        {
          'book_id': 'book-004',
          'title_ar': 'فن البرمجة بلغة دارت',
          'title_en': 'Programming with Dart',
          'return_date': '2026-12-20',
        },
      ],
    },
    {
      'id': 'REQ-2026-1002',
      'status': 'تم الإرسال',
      'created_at': '2026-12-04',
      'location': 'دمشق - باب توما',
      'payment_method': 'تحويل بنكي',
      'payment_reference': 'BNK-5521',
      'total': 43.0,
      'items': [
        {
          'book_id': 'book-002',
          'title_ar': 'الخيميائي',
          'title_en': 'The Alchemist',
          'return_date': '2026-12-14',
        },
        {
          'book_id': 'book-013',
          'title_ar': 'العادات الذرية',
          'title_en': 'Atomic Habits',
          'return_date': '2026-12-16',
        },
      ],
    },
    {
      'id': 'REQ-2026-1003',
      'status': 'مستلمة',
      'created_at': '2026-11-28',
      'location': 'ريف دمشق - مركز الاستلام',
      'payment_method': 'الدفع عند الاستلام',
      'payment_reference': 'REC-1003',
      'total': 34.0,
      'items': [
        {
          'book_id': 'book-007',
          'title_ar': 'تاريخ موجز للزمن',
          'title_en': 'A Brief History of Time',
          'return_date': '2026-12-11',
        },
      ],
    },
  ];

  static const List<Map<String, dynamic>> borrowingHistory = [
    {
      'id': 'REQ-2026-0901',
      'status': 'تمت الإعادة',
      'borrowed_at': '2026-09-10',
      'returned_at': '2026-09-24',
      'book_ids': ['book-001'],
    },
    {
      'id': 'REQ-2026-0918',
      'status': 'تمت الإعادة',
      'borrowed_at': '2026-10-05',
      'returned_at': '2026-10-19',
      'book_ids': ['book-005', 'book-016'],
    },
    {
      'id': 'REQ-2026-0934',
      'status': 'تمت الإعادة',
      'borrowed_at': '2026-10-22',
      'returned_at': '2026-11-05',
      'book_ids': ['book-010'],
    },
    {
      'id': 'REQ-2026-0962',
      'status': 'تمت الإعادة',
      'borrowed_at': '2026-11-12',
      'returned_at': '2026-11-26',
      'book_ids': ['book-022', 'book-023'],
    },
  ];

  static const List<Map<String, dynamic>> notifications = [
    {
      'id': 'not-001',
      'title_ar': 'موعد الإرجاع قريب',
      'title_en': 'Return date approaching',
      'body_ar': 'كتاب تاريخ موجز للزمن يستحق الإرجاع خلال يومين.',
      'body_en': 'A Brief History of Time is due in two days.',
      'created_at': '2026-12-09',
      'is_read': false,
    },
    {
      'id': 'not-002',
      'title_ar': 'تم إرسال طلبك',
      'title_en': 'Request shipped',
      'body_ar':
          'طلب الاستعارة رقم REQ-2026-1002 تم إرسالها إلى موقع الاستلام.',
      'body_en':
          'Borrowing request REQ-2026-1002 has been sent to the pickup location.',
      'created_at': '2026-12-08',
      'is_read': false,
    },
    {
      'id': 'not-003',
      'title_ar': 'تم قبول الطلب',
      'title_en': 'Request accepted',
      'body_ar': 'طلبك لكتاب فن البرمجة بلغة دارت أصبح قيد التحضير.',
      'body_en':
          'Your request for Programming with Dart is now being prepared.',
      'created_at': '2026-12-07',
      'is_read': true,
    },
    {
      'id': 'not-004',
      'title_ar': 'تذكير بالإرجاع',
      'title_en': 'Return reminder',
      'body_ar': 'موعد إرجاع طلب REQ-2026-1003 ما زال مفتوحاً.',
      'body_en': 'The return date for request REQ-2026-1003 is still open.',
      'created_at': '2026-12-06',
      'is_read': true,
    },
  ];
}
