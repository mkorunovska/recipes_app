import 'package:flutter/material.dart';
import 'package:recipes_app/models/category_model.dart';
import 'package:recipes_app/services/api_service.dart';
import 'package:recipes_app/services/notification_service.dart';
import 'package:recipes_app/widgets/category_list.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final List<Category> _category;
  List<Category> _filteredCategory = [];
  bool _isLoading = true;
  bool _isSelected = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final ApiService _apiService = ApiService();
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _loadCategoryist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(fontFamily: "Manrope", fontWeight: FontWeight.bold),
        ),
        toolbarHeight: 95,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        elevation: 10,
        actions: [
          IconButton(
            onPressed: () async {
              await _notificationService.scheduleNotification(
                title: "RecipeBook",
                body: "Don't forget to get the meal of the day!",
                hour: 18,
                minute: 35,
              );
              setState(() {
                _isSelected = !_isSelected;
              });
            },
            icon: Icon(Icons.notifications),
            color: _isSelected
                ? Color.fromARGB(255, 123, 30, 23) 
                : const Color.fromARGB(255, 65, 37, 25),
          ),
        ],
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () async {
                    final randMeal = await _apiService.randomMeal();
                    Navigator.pushNamed(
                      context,
                      "/details",
                      arguments: randMeal,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: Text(
                    "Get the meal of the day",
                    style: TextStyle(
                      fontFamily: "Manrope",
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                ),

                SizedBox(height: 18),

                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: 'Search for categories',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      hintStyle: TextStyle(fontFamily: "Manrope"),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                      _filterCategory(value);
                    },
                  ),
                ),
                Expanded(
                  child: _filteredCategory.isEmpty && _searchQuery.isNotEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.search_off,
                                size: 64,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'No Category found',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                  fontFamily: "Manrope",
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: CategoryList(category: _filteredCategory),
                        ),
                ),
              ],
            ),
    );
  }

  void _loadCategoryist() async {
    final categoryList = await _apiService.loadCategoryList();

    setState(() {
      _category = categoryList;
      _filteredCategory = categoryList;
      _isLoading = false;
    });
  }

  void _filterCategory(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredCategory = _category;
      } else {
        _filteredCategory = _category
            .where(
              (category) =>
                  category.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }
}
