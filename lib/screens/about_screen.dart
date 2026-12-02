import 'package:flutter/material.dart';

// The 4th required screen, on the second bottom-nav tab.
// It needs no state, so it is a StatelessWidget.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Icon(Icons.water_drop, size: 64, color: Colors.blue),
          SizedBox(height: 8),
          Text(
            'MINUM',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Text('Version 1.0', textAlign: TextAlign.center),
          SizedBox(height: 16),
          Text(
            'Log the glasses you drink each day and see your progress '
            'toward a daily goal.',
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.school),
              title: Text('CSCI 4311 Mobile Application Development'),
              subtitle: Text('Section 1 · Topic #10 Water Tracker'),
            ),
          ),
          SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Mohammad Salehuddin bin Iwan'),
                  subtitle: Text('2316587'),
                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Muhammad Adli bin Mohamad Tamrin'),
                  subtitle: Text('2314323'),
                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Rusyaidi bin Mohd Husni'),
                  subtitle: Text('2310491'),
                ),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Muhamad Imran Husaini bin Munshi'),
                  subtitle: Text('2314889'),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: Icon(Icons.lightbulb_outline),
              title: Text('Tip'),
              subtitle: Text('8 glasses of 250 ml = 2 litres'),
            ),
          ),
        ],
      ),
    );
  }
}
