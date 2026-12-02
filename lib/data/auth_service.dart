/// خدمة إدارة التوثيق وتخزين بيانات المستخدمين في الذاكرة أثناء تشغيل التطبيق
class AuthService {
  // Singleton pattern for easy global access
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // In-memory user database (username -> password)
  final Map<String, String> _users = {
    'nada': '123456',
    'admin': 'admin123',
  };

  String? _currentUser;

  String? get currentUser => _currentUser;

  /// تسجيل دخول المستخدم
  /// يُرجع رسالة الخطأ إن وجد، أو null في حال النجاح
  String? login(String username, String password) {
    final cleanUser = username.trim();
    final cleanPass = password.trim();

    if (cleanUser.isEmpty || cleanPass.isEmpty) {
      return 'جميع الحقول مطلوبة، يرجى ملء اسم المستخدم وكلمة المرور.';
    }

    if (!_users.containsKey(cleanUser) || _users[cleanUser] != cleanPass) {
      return 'بيانات الدخول غير صحيحة! اسم المستخدم أو كلمة المرور خاطئة.';
    }

    _currentUser = cleanUser;
    return null; // Success
  }

  /// إنشاء حساب جديد
  /// يُرجع رسالة الخطأ إن وجد، أو null في حال النجاح
  String? register(String username, String password) {
    final cleanUser = username.trim();
    final cleanPass = password.trim();

    if (cleanUser.isEmpty || cleanPass.isEmpty) {
      return 'جميع الحقول مطلوبة، يرجى ملء اسم المستخدم وكلمة المرور.';
    }

    if (_users.containsKey(cleanUser)) {
      return 'اسم المستخدم مسجل مسبقاً! يرجى اختيار اسم آخر.';
    }

    _users[cleanUser] = cleanPass;
    _currentUser = cleanUser;
    return null; // Success
  }

  void logout() {
    _currentUser = null;
  }
}
