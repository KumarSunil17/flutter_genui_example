# AI Recipe Generator - Flutter GenUI Example

An intelligent recipe generator Flutter application powered by GenUI SDK and Firebase AI. Simply enter a food item, and the app will generate beautiful, structured recipe cards with ingredients, instructions, and cooking details.

## 🍳 Features

- **AI-Powered Recipe Generation**: Enter any food item and get instant recipe suggestions
- **Dynamic UI Generation**: Uses GenUI SDK to automatically generate beautiful recipe cards
- **Structured Recipe Information**: Each recipe includes:
  - Recipe title
  - Category and cuisine type
  - Estimated cooking time
  - Calorie information
  - Complete ingredient list
  - Step-by-step instructions
  - Cooking notes
- **Modern Flutter UI**: Clean, Material Design interface with responsive layouts
- **Real-time Updates**: Recipes appear instantly as they're generated

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.10.1 or higher)
- Dart SDK
- Firebase project with AI capabilities enabled
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_genui_example
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Firebase AI/Vertex AI in your project
   - Download configuration files:
     - `google-services.json` for Android (place in `android/app/`)
     - `GoogleService-Info.plist` for iOS (place in `ios/Runner/`)
     - `GoogleService-Info.plist` for macOS (place in `macos/Runner/`)
   - The `firebase_options.dart` file should be automatically generated

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Usage

1. Launch the app on your device or emulator
2. Enter a food item in the text field (e.g., "chicken curry", "pasta", "chocolate cake")
3. Tap "Send" or press Enter
4. The AI will generate a recipe and display it as a beautiful card with all the details
5. Generate multiple recipes by entering different food items

## 🏗️ Project Structure

```
lib/
├── main.dart              # Main application entry point and GenUI setup
├── recipe_model.dart      # Recipe data model
├── recipe_card.dart       # Custom widget for displaying recipes
└── firebase_options.dart  # Firebase configuration (auto-generated)
```

## 🛠️ Technologies Used

- **Flutter**: Cross-platform UI framework
- **GenUI SDK** (`genui: ^0.5.1`): Dynamic UI generation framework
- **Firebase AI** (`genui_firebase_ai: ^0.5.1`): AI content generation
- **Firebase Core** (`firebase_core: ^4.2.1`): Firebase integration
- **JSON Schema Builder** (`json_schema_builder: ^0.1.3`): Schema definition for structured data
- **Dynamic Height List View** (`dynamic_height_list_view: ^0.0.2`): Flexible grid layouts

## 🔧 Configuration

### GenUI Setup

The app uses GenUI SDK to dynamically generate UI surfaces. The main components are:

- **GenUiManager**: Manages the catalog of UI components
- **GenUiConversation**: Handles the conversation flow with the AI
- **FirebaseAiContentGenerator**: Generates AI content using Firebase AI

### System Instructions

The AI is configured with system instructions to act as a professional chef, generating structured recipes with specific fields:
- Title
- Category
- Estimated time
- Cuisine
- Calorie information
- Ingredients list
- Instructions
- Notes

## 📦 Dependencies

Key dependencies are listed in `pubspec.yaml`:
- `genui: ^0.5.1` - GenUI SDK for dynamic UI generation
- `genui_firebase_ai: ^0.5.1` - Firebase AI integration for GenUI
- `firebase_core: ^4.2.1` - Firebase core functionality
- `json_schema_builder: ^0.1.3` - JSON schema building utilities
- `dynamic_height_list_view: ^0.0.2` - Dynamic height grid views

## 🎨 Customization

### Recipe Card Styling

Modify `lib/recipe_card.dart` to customize the appearance of recipe cards.

### AI Behavior

Adjust the system instructions in `lib/main.dart` (lines 77-89) to change how the AI generates recipes.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is a Flutter example application demonstrating GenUI SDK capabilities.

## 🔗 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [GenUI SDK Documentation](https://pub.dev/packages/genui)
- [Firebase AI Documentation](https://firebase.google.com/docs/ai)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

## 📝 Notes

- Ensure Firebase AI/Vertex AI is properly configured in your Firebase project
- The app requires an active internet connection to generate recipes
- Recipe generation may take a few seconds depending on network conditions
