import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../models/category.dart';
import '../widgets/food_card.dart';
import 'item_details_screen.dart';
import 'cart_screen.dart';

class CategoryItemsScreen extends StatefulWidget {
  final FoodCategory category;

  const CategoryItemsScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryItemsScreen> createState() => _CategoryItemsScreenState();
}

class _CategoryItemsScreenState extends State<CategoryItemsScreen> {
  final _appData = AppData();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _appData.addListener(_onAppDataChanged);
  }

  void _onAppDataChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _appData.removeListener(_onAppDataChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allCategoryItems = _appData.getItemsByCategory(widget.category.id);
    final filteredItems = allCategoryItems.where((item) {
      return item.name.contains(_searchQuery) ||
          item.description.contains(_searchQuery);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.title),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              if (_appData.cartCount > 0)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.amber,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '${_appData.cartCount}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Header category description & Search
          Container(
            padding: const EdgeInsets.all(16),
            color: widget.category.color.withOpacity(0.08),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: widget.category.color,
                  child: Icon(widget.category.icon, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'قائمة ${widget.category.title}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'اختر من بين ${allCategoryItems.length} صنفاً شهياً',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Search Field
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (val) {
                setState(() {
                  _searchQuery = val.trim();
                });
              },
              decoration: InputDecoration(
                hintText: 'بحث في قسم ${widget.category.title}...',
                prefixIcon: const Icon(Icons.search),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),

          // Items List
          Expanded(
            child: filteredItems.isEmpty
                ? const Center(
                    child: Text('لا توجد أصناف تطابق البحث في هذا القسم.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredItems.length,
                    itemBuilder: (ctx, index) {
                      final item = filteredItems[index];
                      return FoodCard(
                        item: item,
                        onTap: () {
                          // Navigate to Item Details Screen passing selected item
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ItemDetailsScreen(item: item),
                            ),
                          );
                        },
                        onAddToCart: () {
                          _appData.addToCart(item);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('تمت إضافة ${item.name} إلى السلة'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
