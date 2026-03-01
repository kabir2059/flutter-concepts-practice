import 'package:flutter/material.dart';
import 'package:qwert/homepage_screen.dart';

class DetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: ListView(
          children: [
            Text("This is details screen"),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Go to Home"),
              onPressed: () {
                Navigator.pop(
                  context,
                  MaterialPageRoute(builder: (context) => HomepageScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
