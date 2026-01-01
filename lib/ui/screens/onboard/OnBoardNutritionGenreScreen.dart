import 'package:flutter/material.dart';
import 'package:nutrition_app/ui/screens/onboard/on_board_summary_screen.dart';
import 'package:provider/provider.dart';
import 'package:nutrition_app/models/user_data.dart';

class OnBoardNutritionGenreScreen extends StatefulWidget {
  const OnBoardNutritionGenreScreen({super.key});

  @override
  State<OnBoardNutritionGenreScreen> createState() =>
      _OnBoardNutritionGenreScreenState();
}

class _OnBoardNutritionGenreScreenState
    extends State<OnBoardNutritionGenreScreen> {
  int currentStep = 0;

  final List<String> steps = [
    'Carb',
    'Protein',
    'Fat',
    'Fiber',
    'Method Cooking',
    'Dish Type',
  ];

  final Map<String, List<String>> options = {
    'Carb': ['Cơm', 'Bún', 'Phở', 'Mì'],
    'Protein': ['Bò', 'Gà', 'Heo', 'Cá'],
    'Fat': ['Dầu', 'Bơ', 'Mỡ'],
    'Fiber': ['Rau cải', 'Bông cải', 'Cà rốt'],
    'Method Cooking': ['Xào', 'Chiên', 'Nướng', 'Luộc'],
    'Dish Type': ['Món Chay', 'Món Mặn'],
  };

  /// icon minh họa (nhẹ, không cần asset)
  final Map<String, IconData> iconMap = {
    'Cơm': Icons.rice_bowl,
    'Bún': Icons.ramen_dining,
    'Phở': Icons.soup_kitchen,
    'Mì': Icons.lunch_dining,

    'Bò': Icons.set_meal,
    'Gà': Icons.egg,
    'Heo': Icons.restaurant,
    'Cá': Icons.set_meal_outlined,

    'Dầu': Icons.water_drop,
    'Bơ': Icons.icecream,
    'Mỡ': Icons.opacity,

    'Rau cải': Icons.eco,
    'Bông cải': Icons.grass,
    'Cà rốt': Icons.agriculture,

    'Xào': Icons.local_fire_department,
    'Chiên': Icons.whatshot,
    'Nướng': Icons.outdoor_grill,
    'Luộc': Icons.soup_kitchen,

    'Món Chay': Icons.spa,
    'Món Mặn': Icons.restaurant_menu,
  };

  final Map<String, String> selectedValues = {};

  bool get isStepSelected =>
      selectedValues.containsKey(steps[currentStep]);

  @override
  Widget build(BuildContext context) {
    final stepKey = steps[currentStep];
    final stepOptions = options[stepKey]!;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: LinearProgressIndicator(
          value: (currentStep + 1) / steps.length,
          backgroundColor: Colors.grey.shade300,
          valueColor:
          const AlwaysStoppedAnimation<Color>(Color(0xFF0072FD)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              stepKey,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Choose one option you prefer",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            /// GRID CARD
            Expanded(
              child: GridView.builder(
                itemCount: stepOptions.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final item = stepOptions[index];
                  final isSelected =
                      selectedValues[stepKey] == item;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedValues[stepKey] = item;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0072FD)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF0072FD)
                              : Colors.grey.shade300,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            iconMap[item] ?? Icons.fastfood,
                            size: 48,
                            color: isSelected
                                ? Colors.white
                                : Colors.black87,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            item,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (currentStep > 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() => currentStep--);
                  },
                  child: const Text('Back'),
                ),
              ),
            if (currentStep > 0) const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: isStepSelected
                    ? () {
                  if (currentStep < steps.length - 1) {
                    setState(() => currentStep++);
                  } else {
                    final userData =
                    context.read<UserData>();

                    userData.setNutritionGenre(
                      carb: selectedValues['Carb']!,
                      protein: selectedValues['Protein']!,
                      fat: selectedValues['Fat']!,
                      fiber: selectedValues['Fiber']!,
                      cookingMethod:
                      selectedValues['Method Cooking']!,
                      dishType:
                      selectedValues['Dish Type']!,
                    );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                        const OnBoardSummaryScreen(),
                      ),
                    );
                  }
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0072FD),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  currentStep == steps.length - 1
                      ? 'Continue'
                      : 'Next',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
