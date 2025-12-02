import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'add_activity_page.dart';
import 'activity_detail_page.dart';
import 'model/activity_model.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;

  const HomePage({super.key, required this.onToggleTheme, required this.isDark});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  int totalPoints = 0;

  List<Activity> activities = [];
  List<Activity> filteredActivities = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // ---------------------------------
  // LOAD & SAVE LOCAL STORAGE
  // ---------------------------------
  void _loadData() async {
    final pref = await SharedPreferences.getInstance();
    final str = pref.getString('activities');

    if (str != null) {
      activities =
          (jsonDecode(str) as List).map((e) => Activity.fromJson(e)).toList();
      filteredActivities = List.from(activities);
    }

    _calculatePoints();

    setState(() {});
  }

  void _saveData() async {
    final pref = await SharedPreferences.getInstance();
    pref.setString(
        'activities', jsonEncode(activities.map((e) => e.toJson()).toList()));

    _calculatePoints();
  }

  // ---------------------------------
  // BONUS FEATURE: HITUNG POINT
  // ---------------------------------
  void _calculatePoints() {
    int pts = 0;

    for (var a in activities) {
      if (a.isDone) pts += 5;
    }

    totalPoints = pts;
  }

  // ---------------------------------
  // CRUD LOGIC
  // ---------------------------------
  void _addActivity(Activity a) {
    setState(() {
      activities.insert(0, a);
      filteredActivities = List.from(activities);
    });
    _saveData();
  }

  void _deleteActivity(Activity a) {
    setState(() {
      activities.remove(a);
      filteredActivities = List.from(activities);
    });
    _saveData();
  }

  // ---------------------------------
  // SEARCH
  // ---------------------------------
  void _search(String q) {
    setState(() {
      filteredActivities = activities
          .where((a) => a.name.toLowerCase().contains(q.toLowerCase()))
          .toList();
    });
  }

  // ---------------------------------
  // NAV BAR
  // ---------------------------------
  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (c) => AddActivityPage()),
      ).then((value) {
        if (value != null) _addActivity(value);
      });
    }

    if (index == 2) {
      widget.onToggleTheme();
    }
  }

  // ---------------------------------
  // UI
  // ---------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Activity Tracker"),
        actions: [
          IconButton(
            icon: Icon(widget.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: widget.onToggleTheme,
          )
        ],
      ),

      body: Column(
        children: [
          // -------------------
          // TOTAL BONUS POINT UI
          // -------------------
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Icon(Icons.star, color: Colors.yellow, size: 32),
                const SizedBox(width: 10),
                Text(
                  "Total Poin: $totalPoints",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),

          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari aktivitas...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: _search,
            ),
          ),

          Expanded(
            child: filteredActivities.isEmpty
                ? const Center(child: Text("Belum ada aktivitas"))
                : ListView.builder(
              itemCount: filteredActivities.length,
              itemBuilder: (context, index) {
                final a = filteredActivities[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(a.name),
                    subtitle: Text(
                        "${a.category} • ${a.duration} jam • ${a.isDone ? "Selesai" : "Belum"}"),
                    trailing:
                    const Icon(Icons.arrow_forward_ios, size: 16),

                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) =>
                              ActivityDetailPage(activity: a, index: index),
                        ),
                      );

                      if (result == "delete") {
                        _deleteActivity(a);
                      } else if (result == "update") {
                        _saveData();
                        setState(() {});
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: "Tambah",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.brightness_6),
            label: "Theme",
          ),
        ],
      ),
    );
  }
}
