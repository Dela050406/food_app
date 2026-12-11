import 'dart:convert';
import 'dart:io';

import 'package:food_app/features/home/infrastructure/remote/meal_dto.dart';
import 'package:http/http.dart' as http;

class MealApi {
  final String url = 'https://www.themealdb.com/api/json/v1/1/search.php?s=';

  Future<List<MealDto>> getMeals() async {
    final http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == HttpStatus.ok) {
      final List jsons = jsonDecode(response.body)['meals'];
      return jsons.map((json) => MealDto.fromJson(json)).toList();
    }

    throw Exception('Failed to load meals');
  }
}
