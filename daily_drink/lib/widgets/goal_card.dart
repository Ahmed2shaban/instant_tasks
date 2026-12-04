import 'package:flutter/material.dart';

class GoalCard extends StatelessWidget {
  final int goal;
  const GoalCard({super.key, required this.goal});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 245, 189, 93),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color.fromARGB(255, 111, 77, 9)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Daily Hydration Goal',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 136, 93, 11),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text('Target: $goal Cups per day'),
            ],
          ),
          Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQEp8cjkjlNv8Kv2xhD1FNkyWyFoOwfgGeagESr-zI36w&s=10',
            width: 100,
            height: 100,
          ),
        ],
      ),
    );
  }
}
