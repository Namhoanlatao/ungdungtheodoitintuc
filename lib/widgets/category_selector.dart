import 'package:flutter/material.dart';
import 'package:tintuc/main.dart';

class CategorySelector extends StatelessWidget {
  final List<String> categories;
  final String selected;
  final Function(String) onSelected;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60, 
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selected;

          return GestureDetector(
            onTap: () => onSelected(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
     
                  color: isSelected ? TintucApp.kAccentColor : Colors.white,
                  borderRadius: BorderRadius.circular(30),

                  border: Border.all(
                      color: isSelected
                          ? Colors.transparent
                          : Colors.grey.shade300,
                      width: 1),

                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                              color: TintucApp.kAccentColor.withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 4))
                        ]
                      : []),
              alignment: Alignment.center,
              child: Text(
                category.toUpperCase(), 
                style: TextStyle(
                    color: isSelected ? Colors.white : TintucApp.kPrimaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    letterSpacing: 0.8),
              ),
            ),
          );
        },
      ),
    );
  }
}
