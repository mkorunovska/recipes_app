import 'package:flutter/material.dart';
import 'package:recipes_app/models/category_model.dart';
import 'package:recipes_app/models/meal_model.dart';
import 'package:recipes_app/services/api_service.dart';
import 'package:recipes_app/widgets/meal_grid.dart';

class MealsPage extends StatefulWidget {
  const MealsPage({super.key});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  late final List<Meal> _meal;
  late Category _category;
  List<Meal> _filteredMeal = [];
  List<Meal> _favouriteMeals = [];

  bool _isLoading = true;
  bool _isSearching = false;
  String _searchQuery = '';

  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  bool _initialized = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _category = ModalRoute.of(context)!.settings.arguments as Category;
      _loadMealList(n: 14);
      _initialized = true;
    }
  }

  void _toggleFavorite(Meal meal) {
    setState(() {
      final exists = _favouriteMeals.any((m) => m.id == meal.id);
      if (exists) {
        _favouriteMeals.removeWhere((m) => m.id == meal.id);
      } else {
        _favouriteMeals.add(meal);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Meals',
          style: TextStyle(fontFamily: "Manrope", fontWeight: FontWeight.bold),
        ),
        toolbarHeight: 95,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        elevation: 10,
        actions: [
          IconButton(
            onPressed: (){
              Navigator.pushNamed(context, "/favourites",
              arguments: _favouriteMeals);
            }, 
            icon: const Icon(Icons.favorite))
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SizedBox(height: 18,),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search for a meal',
                      hintStyle: TextStyle(fontFamily: "Manrope"),
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                      _filterMeal(value);
                    },
                  ),
                ),
                Expanded(
                  child: _filteredMeal.isEmpty && _searchQuery.isNotEmpty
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
                                'No Meal found',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: _isSearching
                                    ? null
                                    : () async {
                                        await _searchMeal(_searchQuery);
                                      },
                                child: _isSearching
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text('Search in API'),
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: MealGrid(
                            meals: _filteredMeal,
                            favoriteMeals: _favouriteMeals,
                            toggleFavoriteStatus: _toggleFavorite,
                          ),
                        ),
                ),
              ],
            ),
    );
  }

  void _loadMealList({required int n}) async {
    final mealList = await _apiService.loadMealList(_category.name, n: n);

    setState(() {
      _meal = mealList;
      _filteredMeal = mealList;
      _isLoading = false;
    });
  }

  void _filterMeal(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredMeal = _meal;
      } else {
        _filteredMeal = _meal
            .where(
              (meal) => meal.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  Future<void> _searchMeal(String query) async {
    if (query.isEmpty) return;

    setState(() {
      _isSearching = true;
    });

    final meal = await _apiService.searchMealByName(query.toLowerCase());

    setState(() {
      _isSearching = false;
      if (meal != null) {
        _filteredMeal = [meal];
      } else {
        _filteredMeal = [];
      }
    });
  }
}
