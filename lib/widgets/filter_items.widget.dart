import 'package:flutter/material.dart';

class FilterItems extends StatelessWidget {
  final String resultItems;

  const FilterItems({super.key, required this.resultItems});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.3),
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$resultItems resultados", style: TextStyle(color: Colors.black)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Filtrar (2)", style: TextStyle(color: Colors.blue)),
              Icon(Icons.keyboard_arrow_down_rounded, color: Colors.blue),
            ],
          ),
        ],
      ),
    );
  }
}
