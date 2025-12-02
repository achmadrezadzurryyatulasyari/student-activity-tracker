import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'home_page.dart';


void main() => runApp(const StudentApp());


class StudentApp extends StatefulWidget {
  const StudentApp({super.key});


  @override
  State<StudentApp> createState() => _StudentAppState();
}


class _StudentAppState extends State<StudentApp> {
  bool isDarkMode = false;


  @override
  void initState() {
    super.initState();
    _loadTheme();
  }


  void _loadTheme() async {
    final pref = await SharedPreferences.getInstance();
    setState(() => isDarkMode = pref.getBool('darkMode') ?? false);
  }


  void _toggleTheme() async {
    final pref = await SharedPreferences.getInstance();
    setState(() => isDarkMode = !isDarkMode);
    pref.setBool('darkMode', isDarkMode);
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home: HomePage(onToggleTheme: _toggleTheme, isDark: isDarkMode),
    );
  }
}