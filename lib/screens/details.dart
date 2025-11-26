import 'dart:io';

import 'package:flutter/material.dart';
import 'package:recipes_app/models/details_model.dart';
import 'package:recipes_app/models/meal_model.dart';
import 'package:recipes_app/services/api_service.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {

  late Details _mealDetail;
  late final Meal _meal;
  final ApiService _apiService = ApiService();
  bool _isLoading = true;

  bool _initialized = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _meal = ModalRoute.of(context)!.settings.arguments as Meal;
      _loadMealDetailsList();
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SizedBox(
            height: size.height,
            child: Stack(
              children: [
                Container(
                  height: size.height * 0.55,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(_mealDetail.image),
                      fit: BoxFit.cover
                    )
                  ),
                ),
                Positioned(
                  top: 50,left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.black38,
                    child: InkWell(
                      onTap: () => {Navigator.pop(context)},
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                      ),
                    ),
                  )
                ),
          
                Positioned(
                  bottom: 5,
                  child: Container(
                    height: size.height*0.5,
                    width: size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(topRight: Radius.circular(50)),
                      color: const Color.fromARGB(255, 253, 248, 244)
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          Text(
                            _mealDetail.name,
                            style: TextStyle(
                              fontSize: 30,
                              fontFamily: "Manrope",
                              fontWeight: FontWeight.bold
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 20,),
                          Icon(Icons.receipt_long_rounded,),
                          Text(
                            _mealDetail.ingredients.join('\n'), 
                            textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: "Manrope"),
                          ),
                          SizedBox(height: 20,),
                          Text(
                            'Instructions', 
                            style: TextStyle(fontFamily: "Manrope", fontWeight: FontWeight.bold),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Text(
                              _mealDetail.instructions, 
                              textAlign: TextAlign.center,
                              softWrap: true,
                              overflow: TextOverflow.visible,
                              style: TextStyle(fontFamily: "Manrope"),
                            ),
                          ),
                          Text(
                            'Link to recipe', 
                            style: TextStyle(fontFamily: "Manrope", fontWeight: FontWeight.bold),
                          ),
                          Text(
                            _mealDetail.youtubeLink, 
                            textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: "Manrope",fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
      );
  }

  void _loadMealDetailsList() async {
    final mealDetailsList = await _apiService.loadMealDetailsList(_meal.id);
    
    if (mealDetailsList == null) {
      setState(() {
        _isLoading=false;
      });
      return;
    }
    setState(() {
      _mealDetail = mealDetailsList;
      _isLoading = false;
    });
  }

}