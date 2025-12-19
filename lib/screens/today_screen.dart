import 'package:flutter/material.dart';
import 'package:meditation_app/constants.dart'; 
import 'package:meditation_app/widgets/bottom_nav_bar.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Today's Tasks",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF2BEA1),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      bottomNavigationBar: const BottomNavBar(),
      body: PopScope(
        onPopInvokedWithResult: (didPop, result) {
        },
        child: todayTasks.isEmpty
            ? _buildEmptyState()
            : _buildTasksList(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.calendar_today_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 20),
          const Text(
            "No tasks for today!",
            style: TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          const Text("Add some exercises to get started"),
        ],
      ),
    );
  }

  Widget _buildTasksList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      itemCount: todayTasks.length,
      itemBuilder: (context, index) {
        String task = todayTasks[index];
        bool isDone = completedTasks.contains(task);

        return Card(
          elevation: 0,
          margin: const EdgeInsets.symmetric(vertical: 5),
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: Colors.grey.withOpacity(0.2)),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            leading: GestureDetector(
              onTap: () {
                setState(() {
                  if (isDone) {
                    completedTasks.remove(task);
                  } else {
                    completedTasks.add(task);
                  }
                });
                if (!isDone) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Great job! $task completed"), duration: const Duration(seconds: 1)),
                  );
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: isDone ? Colors.green : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDone ? Colors.green : Colors.grey,
                    width: 2,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: isDone
                      ? const Icon(Icons.check, size: 20, color: Colors.white)
                      : const Icon(Icons.circle, size: 20, color: Colors.transparent),
                ),
              ),
            ),
            title: Text(
              task,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                decoration: isDone ? TextDecoration.lineThrough : null,
                color: isDone ? Colors.grey : Colors.black87,
              ),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_sweep_outlined, color: Colors.redAccent),
              onPressed: () {
                setState(() {
                  String removedTask = todayTasks[index];
                  todayTasks.removeAt(index);
                  completedTasks.remove(removedTask);
                });
              },
            ),
          ),
        );
      },
    );
  }
}