import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:practice/homepage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isDark = prefs.getBool("isDarkMode") ?? false;

  if (kDebugMode) {
    print("Appis running in debug mode");
  }

  runApp(MyApp(isDarkMode: isDark));
}

class MyApp extends StatefulWidget {
  final bool isDarkMode;
  const MyApp({required this.isDarkMode});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool isDarkMode;
  @override
  void initState() {
    super.initState();
    isDarkMode = widget.isDarkMode;
  }

  void toggleTheme() async {
    setState(() {
      isDarkMode = !isDarkMode;
    });
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isDarkMode", isDarkMode); // here it is used for saving theme
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Lets Practice",
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Homepage(isDarkmode: isDarkMode, onToggleTheme: toggleTheme),
    );
  }
}
