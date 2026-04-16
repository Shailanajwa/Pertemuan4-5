import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {

  final String title;
  final String reward;

  const QuestWidget({
    super.key,
    required this.title,
    required this.reward,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color.fromARGB(255, 203, 62, 109).withAlpha(50),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 201, 116, 143),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.black.withAlpha(20),
                  )
                ),
                child: const Icon(Icons.task_alt, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded( 
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    Text("Reward: $reward",
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  } 
}