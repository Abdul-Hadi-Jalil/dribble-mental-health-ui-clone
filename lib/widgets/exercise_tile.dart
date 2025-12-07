import 'package:flutter/material.dart';

class ExerciseTile extends StatelessWidget {
  final IconData icon;
  final String exerciseName;
  final String noOfExercises;
  final Color containerColor;
  const ExerciseTile({
    super.key,
    required this.icon,
    required this.exerciseName,
    required this.noOfExercises,
    required this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: containerColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          exerciseName,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(noOfExercises),
        trailing: Icon(Icons.more_horiz),
      ),
    );
  }
}
