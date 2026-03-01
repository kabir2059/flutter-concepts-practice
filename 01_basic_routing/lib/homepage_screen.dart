import 'package:flutter/material.dart';
import 'package:qwert/details_screen.dart';

class HomepageScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Home")),
        body: ListView(
          children: [
            Text("This is home screen"),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Go to Details"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DetailsScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
