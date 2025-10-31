import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void showTaskSheet(BuildContext parentContext) {
  showModalBottomSheet(
    context: parentContext,
    isScrollControlled: true,
    backgroundColor: Colors.grey[50],
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      final tasks = ['READING', 'LISTENING', 'SPEAKING', 'WRITING', 'NOTE-TAKING'];
      final Map<String, String> taskStatus = {
        for (var t in tasks) t: 'not_checked'
      };

      // 0 = not_done, 1 = done, 2 = half_done, 3 = not_checked
      final icons = {
        'done': CupertinoIcons.check_mark_circled_solid,
        'not_done': CupertinoIcons.clear_circled_solid,
        'half_done': CupertinoIcons.circle_lefthalf_fill,
        'not_checked': CupertinoIcons.circle,
      };

      final colors = {
        'done': Colors.greenAccent.shade700,
        'not_done': Colors.redAccent.shade200,
        'half_done': Colors.orangeAccent.shade200,
        'not_checked': Colors.grey.shade400,
      };

      return StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 20,
              right: 20,
              top: 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const Text(
                  "STUDENT TASK STATUS",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),

                // Task items
                ...tasks.map((task) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          task,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        Row(
                          children: ['done',  'half_done', 'not_done','not_checked']
                              .map((status) => IconButton(
                            icon: Icon(
                              icons[status],
                              color: taskStatus[task] == status
                                  ? colors[status]
                                  : Colors.grey.shade300,
                              size: 26,
                            ),
                            onPressed: () {
                              setState(() => taskStatus[task] = status);
                            },
                          ))
                              .toList(),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    minimumSize: const Size(double.infinity, 48),
                  ),
                  onPressed: () {
                    // Convert each status to a number
                    String convert(String s) {
                      switch (s) {
                        case 'done':
                          return '3';
                        case 'half_done':
                          return '2';
                        case 'not_done':
                          return '1';
                        default:
                          return '0';
                      }
                    }

                    final dataString =
                        taskStatus.values.map(convert).join() + "_2025-10-25";
                    Navigator.pop(context); // safely close the sheet

                    // use the parentContext safely after close
                    Future.delayed(const Duration(milliseconds: 150), () {
                      debugPrint(dataString); // prints like "21120_2025-10-25"
                      ScaffoldMessenger.of(parentContext).showSnackBar(
                        SnackBar(content: Text("Saved: $dataString")),
                      );
                    });
                  },
                  child: const Text(
                    "SAVE",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      );
    },
  );
}
