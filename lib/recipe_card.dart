import 'package:dynamic_height_list_view/dynamic_height_view.dart';
import 'package:flutter/material.dart';

import 'recipe_model.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({required this.data, super.key});
  final RecipeModel data;
  @override
  Widget build(BuildContext context) {
    final verticalDivider = Container(
      margin: .symmetric(horizontal: 6),
      height: 14,
      width: 1.5,
      color: Theme.of(context).primaryColor,
    );
    return Card(
      margin: .all(16),
      child: Padding(
        padding: .all(16),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 6,
          children: [
            Text(data.title, style: TextStyle(fontSize: 18, fontWeight: .bold)),
            Wrap(
              direction: .horizontal,
              crossAxisAlignment: .center,
              children: [
                Text(data.category),
                verticalDivider,
                Text(data.cuisine),
                verticalDivider,
                Text(data.cookingTime),
                verticalDivider,
                Text(data.calorie),
              ],
            ),
            SizedBox(height: 8),
            Text("INGREDIENTS", style: TextStyle(fontSize: 16)),
            Divider(height: 0),
            SizedBox(height: 4),
            DynamicHeightGridView(
              shrinkWrap: true,
              itemCount: data.ingredients.length,
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              builder: (context, index) {
                return Text(data.ingredients[index].toString());
              },
            ),
            SizedBox(height: 4),
            Text("INSTRUCTIONS", style: TextStyle(fontSize: 16)),
            Divider(height: 0),
            SizedBox(height: 4),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Row(
                  crossAxisAlignment: .start,
                  children: [
                    Text("${index + 1}."),
                    SizedBox(width: 12),
                    Expanded(child: Text(data.instructions[index].toString())),
                  ],
                );
              },
              itemCount: data.instructions.length,
            ),
          ],
        ),
      ),
    );
  }
}
