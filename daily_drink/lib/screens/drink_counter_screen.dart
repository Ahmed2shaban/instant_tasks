import 'package:flutter/material.dart';
import '../widgets/goal_card.dart';
import '../widgets/counter_box.dart';
class DrinkCounterScreen extends StatefulWidget {
  const DrinkCounterScreen({super.key});
  @override
  State<DrinkCounterScreen> createState() => _DrinkCounterScreenState();
}
class _DrinkCounterScreenState extends State<DrinkCounterScreen> {
  final int goal = 5;
  int cups = 0;

  void addCup() {
    if (cups < goal) {
      setState(() {
        cups++;
      });
    }
  }

  void removeCup() {
    if (cups > 0) {
      setState(() {
        cups--;
      });
    }
  }

  void resetCups() {
    setState(() {
      cups = 0;
    });
  }

  String getStatusText() {
    if (cups == 0) {
      return 'Start your first cup!👀';
    } else if (cups < 3) {
      return 'Keep going 💪';
    } else if (cups < 5) {
      return 'Almost there! 🔥';
    } else {
      return 'Daily Goal Reached! 😎';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Drink Counter'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 58, 40, 12),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GoalCard(goal: goal),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 72, 39, 13),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Text(
                      'Cups Consumed',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    CounterBox(count: cups, isGoalReached: cups == goal),
                    Text(
                      getStatusText(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 231, 230, 230),
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: removeCup,
                                style: ElevatedButton.styleFrom(
                                 backgroundColor: const Color.fromARGB(12, 82,196,248,),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.all(14),
                                ),
                                child: const Text('-1 Cup'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: addCup,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(250, 255, 174, 0),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.all(14),
                                ),
                                child: const Text('+1 Cup'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: resetCups,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB( 208,94, 94,94,),
                              foregroundColor: const Color.fromARGB(255,239,239,239,),
                              padding: const EdgeInsets.all(14),
                            ),
                            child: const Text('Reset'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
