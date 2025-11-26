import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:recipes_app/models/category_model.dart';
import 'package:recipes_app/models/details_model.dart';
import 'package:recipes_app/models/meal_model.dart';

class ApiService {
  Future<List<Category>> loadCategoryList() async{
    List<Category> categoryList = [];
    
    final detailResponse = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php')
    );

    if(detailResponse.statusCode == 200){
      final detailData = json.decode(detailResponse.body);
      
      final List<dynamic> categories = detailData['categories'];

      for (var c in categories) {
        categoryList.add(Category.fromJson(c));
      }
    }
    return categoryList;
  }

  Future<List<Meal>> loadMealList(String category, {required int n}) async{
    List<Meal> mealList = [];

    final detailResponse = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=${category.toLowerCase()}')
    );

    if(detailResponse.statusCode == 200){
      final detailData = json.decode(detailResponse.body);
      
      final List<dynamic> meals = detailData['meals'];

      for (var m in meals) {
        mealList.add(Meal.fromJson(m));
        if (mealList.length == n) break;
      }
      
    }
    return mealList;
  }

  Future<Meal?> searchMealByName(String query) async {
    try {
      final detailResponse = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=${query.toLowerCase()}'),
      );

      if (detailResponse.statusCode == 200) {
        final detailData = json.decode(detailResponse.body);

        final List<dynamic>? meals = detailData['meals'];

        if(meals ==null || meals.isEmpty){
           return null;
        }

        return Meal.fromJson(meals[0]);
      }
      return null;
    } catch (e) {
        return null;
    }
  }

  Future<Details?> loadMealDetailsList(String mealId) async {
    try{
      final detailResponse = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$mealId'),
      );

      if (detailResponse.statusCode == 200) {
        final detailData = json.decode(detailResponse.body);
          
        final List<dynamic>? meals = detailData['meals']; 

        if(meals ==null || meals.isEmpty){
           return null;
        }
        return Details.fromJson(meals[0]);
      }
      return null;
    }catch(e){
      return null;
    }
  }
  
  Future<Meal?> randomMeal() async {
    try {
       final detailResponse = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
        );
        
        if (detailResponse.statusCode == 200) {
          final detailData = json.decode(detailResponse.body);
          
          final List<dynamic>? meals = detailData['meals'];
          
          if (meals == null || meals.isEmpty) return null;
          
          return Meal.fromJson(meals[0]);
          }
          return null;
    } catch (e) {
        return null;
    }
  }

}
