import 'package:flutter/material.dart';

void main() {
  dartFundamentals();
  runApp(MyApp());
}

// PART II - Dart Fundamentals
void dartFundamentals() {
  int age = 20;
  double grade = 98.8;
  String name = "Raymundo";
  bool isStudent = true;

  //list and map creation
  List<String> subjects = ["OOP", "Programming", "Domain"];
  Map<String, int> scores = {"OOP": 95, "Programming": 90, "Domain": 98};

  //for loop
  for (int i = 1; i <= 5; i++) {
    print("For Loop: $i");
  }

  int x = 1;
  while (x <= 5) {
    print("While Loop: $x");
    x++;
  }

  //final and const declaration
  final school = "Mater Dei College";
  const published = 1983;


  print("Name: $name, Age: $age, Grade: $grade, Is Student: $isStudent");
  print("Subjects: $subjects");
  print("Scores: $scores");
  print("School: $school, Published: $published");
}

// Main App Widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prelim App',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Home Page with Static UI
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Prelim App"),
        backgroundColor: const Color.fromARGB(255, 40, 0, 109),
      ),
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Steps to Set Up Flutter & Dart:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                '''1. Install Flutter SDK\n2. Install Dart SDK\n3. Use VS Code or Android Studio\n4. Run flutter doctor\n5. Create project: flutter create project_name\n6. Open folder\n7. Run: flutter run''',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "Flutter vs. Dart\n Flutter is the framework.\nDart is the programming language.",
                style: TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 0, // Static nav
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}