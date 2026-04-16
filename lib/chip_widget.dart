import 'package:flutter/material.dart';
class ChipWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color backgroundColor;
  final Color borderColor;

  const ChipWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.backgroundColor,
    required this.borderColor,
    });
  
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 106, 19, 48).withAlpha(30),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color.fromARGB(255, 130, 47, 75),
          width: 1
        )
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: backgroundColor,
            size: 18,
          ),
          SizedBox(width: 4),
          Text("$label: " ),
          Text("$value",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: backgroundColor
            ))
        ],
      ),
    );
  }
}