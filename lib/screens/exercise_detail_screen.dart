import 'package:flutter/material.dart';
import 'package:meditation_app/constants.dart';

class ExerciseDetailScreen extends StatefulWidget {
  final Map<String, String> exercise;
  const ExerciseDetailScreen({super.key, required this.exercise});

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  @override
  Widget build(BuildContext context) {
    bool isFavorite = favoriteExercises.any((item) => item['title'] == widget.exercise['title']);
    List<String> allPlans = widget.exercise['plans']!.split(',');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.exercise['title']!),
        backgroundColor: const Color(0xFFF2BEA1),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
            onPressed: () {
              setState(() {
                if (isFavorite) {
                  favoriteExercises.removeWhere((item) => item['title'] == widget.exercise['title']);
                } else {
                  favoriteExercises.add(widget.exercise);
                }
              });
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("About ${widget.exercise['title']}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(widget.exercise['info']!, style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 20),
            const Text("Choose a Training Plan:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: kBlueColor)),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: allPlans.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 0,
                    color: kBlueLightColor.withOpacity(0.2),
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      leading: CircleAvatar(backgroundColor: kBlueColor, child: Text("${index + 1}", style: const TextStyle(color: Colors.white))),
                      title: Text(allPlans[index], style: const TextStyle(fontWeight: FontWeight.w600)),
                      trailing: IconButton(
                        icon: const Icon(Icons.add_circle, color: Colors.green),
                        onPressed: () {
                          setState(() {
                            todayTasks.add("${widget.exercise['title']}: ${allPlans[index]}");
                          });
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Added to Today!")));
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}