import 'package:flutter/material.dart';

class SettingsContainer extends StatelessWidget {
  final Widget child;

  const SettingsContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0x11000000), // subtle border
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// 🎨 unified theme colors
class AppColors {
  static const bg = Color(0xFFF6EFE7);
  static const text = Color(0xFF3B2F2F);

  static const primary = Color(0xFFFF4F93); // soft pink (main accent)
  static const secondary = Color(0xFFFF7A59); // warm coral
}

/// 🎯 MATCH TYPE BUTTONS
Widget buildMatchFormatButton({
  required String value,
  required String selectedValue,
  required Function(String) onSelected,
}) {
  final selected = value == selectedValue;

  return GestureDetector(
    onTap: () => onSelected(value),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primary.withOpacity(0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: selected ? AppColors.primary : Colors.black12,
        ),
      ),
      child: Center(
        child: Text(
          value,
          style: TextStyle(
            color: selected ? AppColors.primary : AppColors.text.withOpacity(0.6),
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    ),
  );
}

/// ➕ COUNTER
class CounterBox extends StatelessWidget {
  final int value;
  final Function(int) onChanged;

  const CounterBox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.secondary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => onChanged(value > 1 ? value - 1 : 1),
            child: const Icon(Icons.remove, size: 18),
          ),
          const SizedBox(width: 8),
          Text(
            "$value",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => onChanged(value + 1),
            child: const Icon(Icons.add, size: 18),
          ),
        ],
      ),
    );
  }
}

/// 🎯 START NUMBER
Widget buildStartNumberButton({
  required String value,
  required String selectedValue,
  required Function(String) onSelected,
}) {
  final selected = value == selectedValue;

  return GestureDetector(
    onTap: () => onSelected(value),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.secondary.withOpacity(0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: selected ? AppColors.secondary : Colors.black12,
        ),
      ),
      child: Center(
        child: Text(
          value,
          style: TextStyle(
            color: selected ? AppColors.secondary : AppColors.text.withOpacity(0.6),
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    ),
  );
}

/// 🎯 CHECKOUT MODE
Widget buildCheckoutModeButton({
  required String value,
  required String selectedValue,
  required Function(String) onSelected,
}) {
  final selected = value == selectedValue;

  return GestureDetector(
    onTap: () => onSelected(value),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primary.withOpacity(0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: selected ? AppColors.primary : Colors.black12,
        ),
      ),
      child: Center(
        child: Text(
          value,
          style: TextStyle(
            color: selected ? AppColors.primary : AppColors.text.withOpacity(0.6),
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    ),
  );
}