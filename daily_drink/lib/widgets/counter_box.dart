import 'package:flutter/material.dart';

class CounterBox extends StatelessWidget {
  final int count;
  final bool isGoalReached;
  const CounterBox({
    super.key,
    required this.count,
    required this.isGoalReached,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: isGoalReached? const Color.fromARGB(255, 93, 64, 2): Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
        border: isGoalReached? Border.all(
        color: const Color.fromARGB(255, 143, 104, 26),
            width: 3, ): null,
      ),
      child: Center(
        child: Text(
          '$count',
          style: TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.bold,
            color: isGoalReached
                ? const Color.fromARGB(211, 247, 247, 247)
                : const Color.fromARGB(255, 255, 183, 38),
          ),
        ),
      ),
    );
  }
}
