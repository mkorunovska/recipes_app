import 'package:flutter/material.dart';
import 'package:recipes_app/models/category_model.dart';
import 'package:recipes_app/models/meal_model.dart';
import 'package:recipes_app/services/api_service.dart';
import 'package:recipes_app/widgets/category_grid.dart';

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
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final ApiService _apiService = ApiService();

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
          style: TextStyle(
            fontFamily: "Manrope", 
            fontWeight: FontWeight.bold),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20)
          ),
        elevation: 10,
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SizedBox(height: 10,),
                TextButton(
                  onPressed: () async{
                    final randMeal = await _apiService.randomMeal();   
                    Navigator.pushNamed(context, "/details", arguments: randMeal);
                  }, 
                  style: TextButton.styleFrom(backgroundColor: const Color.fromARGB(255, 214, 197, 182)),
                  child: Text(
                    "Get the meal of the day",
                    style: TextStyle(
                      fontFamily: "Manrope", 
                      fontWeight: FontWeight.bold,
                      color: Colors.brown
                    ),
                  ),
                ),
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
                              const Icon(Icons.search_off, size: 64, color: Colors.grey),
                              const SizedBox(height: 16),
                              const Text(
                                'No Category found',
                                style: TextStyle(fontSize: 18, color: Colors.grey, fontFamily: "Manrope"),
                              ),
                              const SizedBox(height: 8), 
                            ],
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: CategoryGrid(category: _filteredCategory),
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
            .where((category) =>
                category.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

}