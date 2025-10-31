import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'daily_task_save_to_base.dart';

class StudentCard extends StatelessWidget {
  final Map<String, dynamic> student;

  const StudentCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final taskNames = ['READING', 'LISTENING', 'SPEAKING', 'WRITING', 'TASKS'];

    // 3 = done, 2 = half done, 1 = not done, 0 = not checked
    final statuses = [3, 2, 1, 0, 3];

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header section
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.deepPurple.shade400,
                      child: Text(
                        student['name']![0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        '${student['name']!.toUpperCase()} ${student['surname']!.toUpperCase()}',
                        style: TextStyle(
                          color: Colors.deepPurple.shade800,
                          fontWeight: FontWeight.w800,
                          fontSize: 17,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        showTaskSheet(context);
                      },
                        child: Icon(Icons.more_vert, color: Colors.deepPurple.shade300)),
                  ],
                ),

                const SizedBox(height: 16),

                // Task status section
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.deepPurple.shade100,
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(5, (i) {
                      IconData icon;
                      Color color;

                      switch (statuses[i]) {
                        case 3: // done
                          icon = Icons.check_circle_rounded;
                          color = Colors.green.shade600;
                          break;
                        case 2: // half done
                          icon = CupertinoIcons.circle_lefthalf_fill;
                          color = Colors.amber.shade700;
                          break;
                        case 1: // not done
                          icon = Icons.cancel_rounded;
                          color = Colors.redAccent.shade200;
                          break;
                        default: // not checked
                          icon = Icons.radio_button_unchecked_rounded;
                          color = Colors.grey.shade400;
                      }

                      return Column(
                        children: [
                          Icon(icon, color: color, size: 28),
                          const SizedBox(height: 6),
                          Text(
                            taskNames[i],
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: statuses[i] == 0
                                  ? Colors.grey.shade500
                                  : Colors.deepPurple.shade700,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),

                const SizedBox(height: 14),

                // Progress bar (shows completed %)
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: statuses.where((e) => e == 3).length / 5,
                    backgroundColor: Colors.deepPurple.shade100,
                    color: Colors.green.shade500,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
