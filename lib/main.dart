import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_genui_example/firebase_options.dart';
import 'package:flutter_genui_example/recipe_card.dart';
import 'package:flutter_genui_example/recipe_model.dart';
import 'package:genui/genui.dart';
import 'package:genui_firebase_ai/genui_firebase_ai.dart';
import 'package:json_schema_builder/json_schema_builder.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Color(0xffb30b38))),
      home: const MyHomePage(title: 'Flutter Recipe'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final GenUiManager _genUiManager;
  late final GenUiConversation _genUiConversation;
  final TextEditingController _textController = TextEditingController();
  final _surfaceIds = <String>[];

  // Send a message containing the user's text to the agent.
  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    _genUiConversation.sendRequest(UserMessage.text(text));
  }

  // A callback invoked by the [GenUiConversation] when a new UI surface is generated.
  // Here, the ID is stored so the build method can create a GenUiSurface to
  // display it.
  void _onSurfaceAdded(SurfaceAdded update) {
    setState(() {
      _surfaceIds.insert(0, update.surfaceId);
    });
  }

  // A callback invoked by GenUiConversation when a UI surface is removed.
  void _onSurfaceDeleted(SurfaceRemoved update) {
    setState(() {
      _surfaceIds.remove(update.surfaceId);
    });
  }

  @override
  void initState() {
    super.initState();

    _genUiManager = GenUiManager(
      catalog: CoreCatalogItems.asCatalog().copyWith([recipeCard]),
    );

    final contentGenerator = FirebaseAiContentGenerator(
      systemInstruction: '''
        You are a professional chef. Generate structured, easy-to-cook recipes from every time I give you a food item,
        you should generate UI that displays one recipe related to that food item.
        Each recipe should have 
        title,
        category,
        estimated time,
        cuisine,
        calorie,
        list of ingredients,
        instructions,
        notes
        ''',
      catalog: _genUiManager.catalog,
    );

    _genUiConversation = GenUiConversation(
      genUiManager: _genUiManager,
      onError: (error) {
        print(error);
        log(error.toString());
      },
      contentGenerator: contentGenerator,
      onSurfaceAdded: _onSurfaceAdded,
      onSurfaceDeleted: _onSurfaceDeleted,
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _genUiConversation.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _surfaceIds.length,
              itemBuilder: (context, index) {
                // For each surface, create a GenUiSurface to display it.
                final id = _surfaceIds[index];
                return GenUiSurface(
                  host: _genUiConversation.host,
                  surfaceId: id,
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      onSubmitted: (text) {
                        _sendMessage(text);
                        _textController.clear();
                      },
                      decoration: const InputDecoration(
                        hintText: 'Enter a message',
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Send the user's text to the agent.
                      _sendMessage(_textController.text);
                      _textController.clear();
                    },
                    child: const Text('Send'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final _schema = S.object(
  properties: {
    "title": S.string(description: 'The title of the recipe.'),
    "category": S.string(
      description:
          'Preferred time to eat this food i.e. Breakfast, Lunch, Dinner or Snack',
    ),
    "estimated time": S.string(description: 'Estimated time of this recipe'),
    "cuisine": S.string(
      description: 'Origin of this recipe i.e. Italian, Japanese, Indian etc',
    ),
    "calorie": S.string(description: 'Avg calorie count of this recipe'),
    "ingredients": S.list(
      description: 'List of ingredients of the recipe',
      items: S.string(description: "The name and quantity of the ingredient"),
    ),
    "instructions": S.list(
      description: 'List of instructions of the recipe',
      items: S.string(description: "The step of the instruction"),
    ),
    "notes": S.string(description: 'Any note or suggestion for this recipe'),
  },
  required: [
    "title",
    "category",
    "estimated time",
    "cuisine",
    "calorie",
    "ingredients",
    "instructions",
    "notes",
  ],
);
final recipeCard = CatalogItem(
  name: 'RecipeCard',
  dataSchema: _schema,
  widgetBuilder: (CatalogItemContext itemContext) {
    final json = itemContext.data as Map<String, Object?>;
    final recipe = RecipeModel.fromJson(json);

    return RecipeCard(data: recipe);
  },
);
