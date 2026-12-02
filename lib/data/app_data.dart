import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/food_item.dart';
import '../models/cart_item.dart';

class AppData with ChangeNotifier {
  static final AppData _instance = AppData._internal();
  factory AppData() => _instance;
  AppData._internal();

  final List<CartItem> _cart = [];
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  List<CartItem> get cart => List.unmodifiable(_cart);

  int get cartCount => _cart.fold(0, (sum, item) => sum + item.quantity);

  double get cartSubtotal => _cart.fold(0, (sum, item) => sum + item.totalPrice);

  double get deliveryFee => _cart.isEmpty ? 0.0 : 15.0;

  double get cartTotal => cartSubtotal + deliveryFee;

  void addToCart(FoodItem item, {int quantity = 1, String? notes}) {
    final index = _cart.indexWhere((element) => element.foodItem.id == item.id);
    if (index >= 0) {
      _cart[index].quantity += quantity;
      if (notes != null && notes.isNotEmpty) {
        _cart[index].specialInstructions = notes;
      }
    } else {
      _cart.add(CartItem(
        foodItem: item,
        quantity: quantity,
        specialInstructions: notes,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(String foodItemId) {
    _cart.removeWhere((item) => item.foodItem.id == foodItemId);
    notifyListeners();
  }

  void updateQuantity(String foodItemId, int delta) {
    final index = _cart.indexWhere((item) => item.foodItem.id == foodItemId);
    if (index >= 0) {
      _cart[index].quantity += delta;
      if (_cart[index].quantity <= 0) {
        _cart.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // Categories List
  final List<FoodCategory> categories = [
    FoodCategory(
      id: 'main',
      title: 'الأطباق الرئيسية',
      icon: Icons.restaurant,
      color: Colors.deepOrange,
    ),
    FoodCategory(
      id: 'burgers',
      title: 'البرجر والساندوتشات',
      icon: Icons.lunch_dining,
      color: Colors.amber,
    ),
    FoodCategory(
      id: 'appetizers',
      title: 'المقبلات والسلطات',
      icon: Icons.tapas,
      color: Colors.green,
    ),
    FoodCategory(
      id: 'drinks',
      title: 'المشروبات والعصائر',
      icon: Icons.local_bar,
      color: Colors.blue,
    ),
    FoodCategory(
      id: 'desserts',
      title: 'الحلويات',
      icon: Icons.icecream,
      color: Colors.pink,
    ),
  ];

  // Food Items List
  final List<FoodItem> foodItems = [
    // Main Dishes
    FoodItem(
      id: 'm1',
      name: 'كبسة لحم نعيمي فاخرة',
      categoryId: 'main',
      price: 65.0,
      description: 'رز بشاور معطّر ببهارات ندى الخاصة يعلوه قطعة لحم نعيمي طازجة ومطهوة ببطء مع المكسرات والزبيب.',
      imageUrl: 'https://images.unsplash.com/photo-1541832676-9b763b0239ab?w=600',
      rating: 4.9,
      calories: 850,
      prepTimeMinutes: 30,
      isPopular: true,
    ),
    FoodItem(
      id: 'm2',
      name: 'مشاوي مشكلة شواية',
      categoryId: 'main',
      price: 75.0,
      description: 'تشكيلة ممتازة من كباب اللحم، كباب الدجاج، شش طاووق، وريش غنم مع البطاطس والخبز الطازج.',
      imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=600',
      rating: 4.8,
      calories: 920,
      prepTimeMinutes: 25,
      isPopular: true,
    ),
    FoodItem(
      id: 'm3',
      name: 'مندي دجاج على الفحم',
      categoryId: 'main',
      price: 38.0,
      description: 'دجاج محمر على حطب المرخ يقدم مع أرز المندي الحضرمي والطحينة والشطة الخضراء.',
      imageUrl: 'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?w=600',
      rating: 4.7,
      calories: 720,
      prepTimeMinutes: 20,
    ),

    // Burgers
    FoodItem(
      id: 'b1',
      name: 'برجر ندى الفاخر (Truffle Burger)',
      categoryId: 'burgers',
      price: 45.0,
      description: 'شريحتان من لحم الأنجوس مع صوص الترافل الأبيض، جبن الشيدر المعتق والبصل المكرمل.',
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=600',
      rating: 4.9,
      calories: 780,
      prepTimeMinutes: 15,
      isPopular: true,
    ),
    FoodItem(
      id: 'b2',
      name: 'برجر دجاج مقرمش سبايسي',
      categoryId: 'burgers',
      price: 34.0,
      description: 'صدر دجاج مقرمش بخلطة السبايسي الخاصة، خس طازج، مخلل وصوص المايونيز الحار.',
      imageUrl: 'https://images.unsplash.com/photo-1625813506062-0aeb1d7a094b?w=600',
      rating: 4.6,
      calories: 650,
      prepTimeMinutes: 15,
    ),
    FoodItem(
      id: 'b3',
      name: 'ساندوتش كباب لحم بالخبز العربي',
      categoryId: 'burgers',
      price: 28.0,
      description: 'كباب لحم مشوي على الفحم في خبز صاج طازج مع البقدونس، البصل، والحمص.',
      imageUrl: 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?w=600',
      rating: 4.5,
      calories: 540,
      prepTimeMinutes: 12,
    ),

    // Appetizers
    FoodItem(
      id: 'a1',
      name: 'صحن حمص بالمشروم واللحم',
      categoryId: 'appetizers',
      price: 24.0,
      description: 'حمص كريمي ناعم يعلوه لحم مفروم مقلي وزيت زيتون بكر مع الصنوبر المحمص.',
      imageUrl: 'https://images.unsplash.com/photo-1577968897966-3d4325b36b61?w=600',
      rating: 4.7,
      calories: 380,
      prepTimeMinutes: 10,
      isVegetarian: false,
    ),
    FoodItem(
      id: 'a2',
      name: 'سلطة فتوش ملونة',
      categoryId: 'appetizers',
      price: 22.0,
      description: 'خضار طازجة متنوعة مع دبس الرمان، الخبز المحمص والسمق العربي.',
      imageUrl: 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=600',
      rating: 4.8,
      calories: 220,
      prepTimeMinutes: 8,
      isVegetarian: true,
    ),
    FoodItem(
      id: 'a3',
      name: 'بطاطس ودجز بالجبن والهلابينو',
      categoryId: 'appetizers',
      price: 19.0,
      description: 'شرائح بطاطس متبلة مغطاة بصلصة الجبن المذابة وشرائح الهلابينو.',
      imageUrl: 'https://images.unsplash.com/photo-1576107232684-1279f3908594?w=600',
      rating: 4.5,
      calories: 450,
      prepTimeMinutes: 10,
    ),

    // Drinks
    FoodItem(
      id: 'd1',
      name: 'عصير رمان طازج 100%',
      categoryId: 'drinks',
      price: 18.0,
      description: 'عصير رمان طبيعي طازج بدون إضافة سكر.',
      imageUrl: 'https://images.unsplash.com/photo-1621263764928-df1444c5e859?w=600',
      rating: 4.9,
      calories: 140,
      prepTimeMinutes: 5,
      isPopular: true,
      isVegetarian: true,
    ),
    FoodItem(
      id: 'd2',
      name: 'موخيتو بلو لاجون منعش',
      categoryId: 'drinks',
      price: 16.0,
      description: 'مشروب منعش بالنكهة الأزرق، النعناع الطازج، وشرائح الليمون مع الثلاجة.',
      imageUrl: 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      rating: 4.7,
      calories: 160,
      prepTimeMinutes: 5,
      isVegetarian: true,
    ),
    FoodItem(
      id: 'd3',
      name: 'سعودي شامبين فاخر',
      categoryId: 'drinks',
      price: 25.0,
      description: 'مزج بين عصير التفاح، الصودا المنعشة، شرائح البرتقال، التفاح والنعناع.',
      imageUrl: 'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      rating: 4.8,
      calories: 180,
      prepTimeMinutes: 5,
    ),

    // Desserts
    FoodItem(
      id: 'ds1',
      name: 'كنافة ندى بالبستاشيو والجبنة',
      categoryId: 'desserts',
      price: 29.0,
      description: 'كنافة نابلسية ساخنة بالجبن النابلسي المغطاة بالقطر المعطر وفستق الحلبي.',
      imageUrl: 'https://images.unsplash.com/photo-1579372786545-d24232daf58c?w=600',
      rating: 4.9,
      calories: 520,
      prepTimeMinutes: 15,
      isPopular: true,
    ),
    FoodItem(
      id: 'ds2',
      name: 'أم علي بالمكسرات والقشطة',
      categoryId: 'desserts',
      price: 24.0,
      description: 'طاجن أم علي التقليدي بالحليب الساخن والقشطة البلدية واللوز والفستق.',
      imageUrl: 'https://images.unsplash.com/photo-1587314168485-3236d6710814?w=600',
      rating: 4.7,
      calories: 460,
      prepTimeMinutes: 12,
    ),
  ];

  List<FoodItem> getItemsByCategory(String categoryId) {
    return foodItems.where((item) => item.categoryId == categoryId).toList();
  }

  List<FoodItem> searchItems(String query, {bool? vegetarianOnly}) {
    return foodItems.where((item) {
      final matchesSearch = item.name.contains(query) || item.description.contains(query);
      final matchesVeg = vegetarianOnly == true ? item.isVegetarian : true;
      return matchesSearch && matchesVeg;
    }).toList();
  }
}
