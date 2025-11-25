// To parse this JSON data, do
//
//     final recipeModel = recipeModelFromJson(jsonString);

import 'dart:convert';

RecipeModel recipeModelFromJson(String str) =>
    RecipeModel.fromJson(json.decode(str));

String recipeModelToJson(RecipeModel data) => json.encode(data.toJson());

class RecipeModel {
  String? image;
  String title;
  String category;
  String cuisine;
  String calorie;
  List<String> ingredients;
  List<String> instructions;
  String notes;
  String cookingTime;

  RecipeModel({
    this.image,
    required this.title,
    required this.category,
    required this.cuisine,
    required this.calorie,
    required this.ingredients,
    required this.instructions,
    required this.notes,
    required this.cookingTime,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) => RecipeModel(
    image: json["image"] ?? "",
    title: json["title"] ?? "",
    category: json["category"] ?? "",
    cuisine: json["cuisine"] ?? "",
    calorie: json["calorie"] ?? "",
    ingredients: List<String>.from(json["ingredients"].map((x) => x)),
    instructions: List<String>.from(json["instructions"].map((x) => x)),
    notes: json["notes"] ?? "",
    cookingTime: json["estimated time"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "category": category,
    "cuisine": cuisine,
    "calorie": calorie,
    "ingredients": List<dynamic>.from(ingredients.map((x) => x)),
    "instructions": List<dynamic>.from(instructions.map((x) => x)),
    "notes": notes,
    "cooking time": cookingTime,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecipeModel &&
          runtimeType == other.runtimeType &&
          title == other.title;

  @override
  int get hashCode => title.hashCode;
}
