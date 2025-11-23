import 'package:flutter/material.dart';

void main() {
  runApp(const GiftPlannerApp());
}

class GiftPlannerApp extends StatelessWidget {
  const GiftPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFFFEEF2),
        useMaterial3: true,
      ),
      home: AppFrame(child: const MainNavigation()),
    );
  }
}

//
// ======================= MOBILE FRAME WRAPPER =======================
//

class AppFrame extends StatelessWidget {
  final Widget child;
  const AppFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 390, // ukuran layar mobile
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(borderRadius: BorderRadius.circular(28), child: child),
      ),
    );
  }
}

//
// ======================= MAIN NAVIGATION =======================
//

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int index = 0;

  final screens = const [
    HomeScreen(),
    AddEventScreen(),
    ReminderScreen(),
    HistoryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) => setState(() => index = value),
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: "Add",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Reminder",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
        ],
      ),
    );
  }
}

//
// ======================= HOME PAGE =======================
//

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "My Gift Planner",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Upcoming Events",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _eventCard(
              Icons.cake,
              "Birthday",
              "March 21, 2026",
              const Color(0xFFFFB7C5),
            ),
            _eventCard(
              Icons.favorite,
              "Anniversary",
              "May 23, 2026",
              const Color(0xFFFFA6C9),
            ),
            _eventCard(
              Icons.wc,
              "Wedding",
              "June 26, 2026",
              const Color(0xFFFF9DB5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _eventCard(IconData icon, String title, String date, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(date),
      ),
    );
  }
}

//
// ======================= ADD EVENT PAGE =======================
//

class AddEventScreen extends StatelessWidget {
  const AddEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Event"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(decoration: inputField("Event Name")),
            const SizedBox(height: 14),
            TextField(decoration: inputField("Date (YYYY-MM-DD)")),
            const SizedBox(height: 14),
            TextField(decoration: inputField("Gift Idea")),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: const Text("Save Event"),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration inputField(String text) {
    return InputDecoration(
      labelText: text,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

//
// ======================= REMINDER PAGE =======================
//

class ReminderScreen extends StatelessWidget {
  const ReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reminders"), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          reminderItem("Buy gift for Mom", "March 18"),
          reminderItem("Prepare anniversary gift", "May 20"),
          reminderItem("Wedding gift shopping", "June 22"),
        ],
      ),
    );
  }

  Widget reminderItem(String text, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: const Icon(
          Icons.notifications_active,
          color: Colors.pinkAccent,
        ),
        title: Text(text),
        subtitle: Text(date),
      ),
    );
  }
}

//
// ======================= HISTORY PAGE =======================
//

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("History"), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          historyItem("Mom Birthday", "Perfume", "Completed"),
          historyItem("Anniversary", "Necklace", "Done"),
        ],
      ),
    );
  }

  Widget historyItem(String title, String gift, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: const Icon(Icons.check_circle, color: Colors.green),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Gift: $gift"),
        trailing: Text(status, style: const TextStyle(color: Colors.green)),
      ),
    );
  }
}
