import 'package:dribble_mental_health_ui_clone/widgets/emojis.dart';
import 'package:dribble_mental_health_ui_clone/widgets/exercise_tile.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade800,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 25,
                bottom: 20,
              ),
              child: Column(
                children: [
                  // text and icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hey, Abdul!',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            '07 Dec, 2025',
                            style: TextStyle(color: Colors.blue.shade200),
                          ),
                        ],
                      ),

                      Container(
                        color: Colors.blue.shade600,
                        padding: EdgeInsets.all(8),
                        child: Icon(Icons.notifications, color: Colors.white),
                      ),
                    ],
                  ),

                  SizedBox(height: 25),

                  // search bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.shade600,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.white),
                        Text('Search', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),

                  SizedBox(height: 25),

                  // how do you fell
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'How do you feel?',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Icon(Icons.more_horiz, color: Colors.white),
                    ],
                  ),

                  SizedBox(height: 25),

                  // emojis
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // bad/sad
                      Column(
                        children: [
                          Emojis(emoji: '😔'),
                          Text('bad', style: TextStyle(color: Colors.white)),
                        ],
                      ),

                      // fine
                      Column(
                        children: [
                          Emojis(emoji: '😐'),
                          Text('fine', style: TextStyle(color: Colors.white)),
                        ],
                      ),

                      // well
                      Column(
                        children: [
                          Emojis(emoji: '☺️'),
                          Text('well', style: TextStyle(color: Colors.white)),
                        ],
                      ),

                      // excellent
                      Column(
                        children: [
                          Emojis(emoji: '😀'),
                          Text(
                            'excellent',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.all(40),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Exercises',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.more_horiz),
                      ],
                    ),

                    SizedBox(height: 20),

                    // listview of exercises
                    Expanded(
                      child: ListView(
                        children: [
                          ExerciseTile(
                            icon: Icons.favorite,
                            exerciseName: "Speaking Skills",
                            noOfExercises: "15 Exercises",
                            containerColor: Colors.orange,
                          ),
                          ExerciseTile(
                            icon: Icons.person,
                            exerciseName: "Reading Skills",
                            noOfExercises: "20 Exercises",
                            containerColor: Colors.red,
                          ),
                          ExerciseTile(
                            icon: Icons.favorite,
                            exerciseName: "Listening Skills",
                            noOfExercises: "10 Exercises",
                            containerColor: Colors.purple,
                          ),
                          ExerciseTile(
                            icon: Icons.favorite,
                            exerciseName: "Writing Skills",
                            noOfExercises: "13 Exercises",
                            containerColor: Colors.green,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}
