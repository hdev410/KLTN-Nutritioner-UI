import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:nutrition_app/services/token_api.dart';

class ApiService {
  static final ApiClient _client = ApiClient();

  static Future<Map<String, dynamic>> getMealsByDate(String date) async {
    final response = await _client.get('api/auth/meals?date=$date');
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> createDiary(String date) async {
    final response = await _client.post(
      'api/auth/diaries',
      body: {'date': date},
    );
    return jsonDecode(response.body);
  }

  // static Future<Map<String, dynamic>> addFoodToMeal({
  //   required int mealId,
  //   required int foodId,
  //   required int portion,
  //   required int size,
  //   required String date,
  // }) async {
  //   final response = await _client.post(
  //     'api/auth/meals/$mealId/foods',
  //     body: {
  //       'date': date,
  //       'foodId': foodId,
  //       'portion': portion,
  //       'size': size,
  //     },
  //   );
  //   print(response.body);
  //   return jsonDecode(response.body);
  // }

  static Future<Map<String, dynamic>> addFoodToMeal({
    required int mealId,
    required int foodId,
    required int portion,
    required String date,
    double? calories,      // nullable
    double? carbs,
    double? protein,
    double? fat,
    double? fiber,
    double? cholesterol,
    List<Map<String, dynamic>>? ingredientsList,
  }) async {
    // Tạo body, chỉ thêm các trường nếu chúng không null
    final Map<String, dynamic> body = {
      'date': date,
      'foodId': foodId,
      'portion': portion,
    };
    if (ingredientsList != null && ingredientsList.isNotEmpty) {
      body['ingredients_list'] = ingredientsList;
    }
    // Chỉ thêm các giá trị dinh dưỡng nếu được truyền vào
    if (calories != null) body['Calories'] = calories;
    if (carbs != null) body['Carbs'] = carbs;
    if (protein != null) body['Protein'] = protein;
    if (fat != null) body['Fat'] = fat;
    if (fiber != null) body['Fiber'] = fiber;
    if (cholesterol != null) body['Cholesterol'] = cholesterol;

    final response = await _client.post(
      'api/auth/meals/$mealId/foods',
      body: body,
    );

    print(response.body);
    return jsonDecode(response.body);
  }


  static Future<Map<String, dynamic>> updateFoodInMeal({
    required int mealId,
    required int foodId,
    required int portion,
    required String date,
    required List<Map<String, dynamic>> ingredientsList,
  }) async {
    final response = await _client.put(
      'api/auth/meals/$mealId/foods/$foodId',
      body: {'date': date, 'portion': portion,'ingredients_list': ingredientsList,},
    );
    print("RESPONSE STATUS: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");
    return jsonDecode(response.body);
  }

  static Future<void> deleteFoodFromMeal({
    required int mealId,
    required int foodId,
    required String date,
  }) async {
    await _client.delete(
      'api/auth/meals/$mealId/foods/$foodId',
      body: {'date': date},
    );
  }

  static Future<Map<String, dynamic>> getAllFoods() async {
    final response = await _client.get('api/auth/foods');
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getFoodAndIngredient() async {
    final response = await _client.get('api/auth/food-ingredient');
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getFoodAndIngredientChange({
    required int mealId,
    required int foodId,
    required String date,
  }) async {
    final response = await _client.get(
      'api/auth/ingredients?date=$date&foodId=$foodId&mealId=$mealId',
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }



  static Future<Map<String, dynamic>> generateMealFor7Days({
    required String date,
  }) async {
    final res = await _client.post(
      'api/auth/generate-meal-plan',
      body: {
        'date': date,
      },
    );

    print(res.body);
    return jsonDecode(res.body);
  }


  static Future<void> insertNutrtiongenre({
    required String carb,
    required String fat,
    required String protein,
    required String fiber,
    required String cookingMethod,
    required String dishType,
  }) async {
    final response = await _client.post(
      'api/auth/add-nutrition-genre',
      body: {
        'carb': carb,
        'fat': fat,
        'protein': protein,
        'fiber': fiber,
        'cooking_method': cookingMethod,
        'dish_type': dishType,
      },
    );
    print(response.body);
    return jsonDecode(response.body);
  }

}
