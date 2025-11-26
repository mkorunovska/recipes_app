class Details {
  String id;
  String name;
  String image;
  String instructions;
  String youtubeLink;
  List <String> ingredients;
  
  Details({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.youtubeLink,
    required this.ingredients

  });

  static List<String> _ingredientsList(Map<String, dynamic> data) {
    
    List<String> ingredientList = [];

    for (var i = 1; i <= 20; i++) {
      final ingredient = data['strIngredient$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredientList.add(ingredient.toString().trim());
      }
    }
    return ingredientList;
  }

  Details.fromJson(Map<String, dynamic> data)
    : id = (data['idMeal']),
      name = data['strMeal'],
      image = data['strMealThumb'],
      instructions = data['strInstructions'],
      youtubeLink = data['strYoutube'],
      ingredients = _ingredientsList(data);
      
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image': image,
    'instructions' : instructions,
    'youtubeLink' : youtubeLink,
    'ingredients' : ingredients
  }; 
}