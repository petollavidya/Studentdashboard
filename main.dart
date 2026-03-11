import 'package:flutter/material.dart';

void main() {
  runApp(const StudentPortalApp());
}

class StudentPortalApp extends StatefulWidget {
  const StudentPortalApp({super.key});

  @override
  State<StudentPortalApp> createState() => _StudentPortalAppState();
}

class _StudentPortalAppState extends State<StudentPortalApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: MainScreen(
        isDark: isDark,
        toggleTheme: () {
          setState(() {
            isDark = !isDark;//toggle logic
          });
        },
      ),
    );
  }
}
class MainScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback toggleTheme;//voidcallback is synchronous and quick

  const MainScreen({
    super.key,
    required this.isDark,
    required this.toggleTheme,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeView(),
    MarksView(),
    EventsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sastra Student Portal"),
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: widget.toggleTheme,
          )
        ],
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Marks"),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: "Events"),
        ],
      ),
    );
  }
}
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(//it is scrollable column of widgets
      padding: const EdgeInsets.all(16),
      children: [

        // Profile Card
        Card(//material design widget visually separated content from background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: const ListTile(
            leading: CircleAvatar(
              radius: 28,
              child: Icon(Icons.person),
            ),
            title: Text(
              "Petolla Vidya",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            subtitle: Text("CSE • 2nd Year • Sec A"),
          ),
        ),

        const SizedBox(height: 20),

        // 📊 Attendance + CGPA
        Row(
          children: [
            Expanded(//fit to the screen
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text("Attendance"),
                      SizedBox(height: 8),
                      Text(
                        "92.8%",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text("CGPA"),
                      SizedBox(height: 8),
                      Text(
                        "9.2135",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // 📅 Timetable Title
        const Text(
          "Today's Schedule",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        // 🕒 Timetable List
        buildScheduleTile(
          title: "Discrete Structures",
          time: "08:45 - 09:45 AM",
          type: "LECTURE",
          color: Colors.blue,
        ),

        buildScheduleTile(
          title: "Computer Architecture",
          time: "09:45 - 10:45 AM",
          type: "LECTURE",
          color: Colors.blue,
        ),

        buildScheduleTile(
          title: "DBMS",
          time: "10:45 - 11:45 AM",
          type: "LECTURE",
          color: Colors.blue,
        ),

        buildScheduleTile(
          title: "DAA",
          time: "11:45 - 12:45 PM",
          type: "LECTURE",
          color: Colors.blue,
        ),

        buildScheduleTile(
          title: "Lunch Break",
          time: "01:00 - 02:00 PM",
          type: "REST",
          color: Colors.grey,
        ),

        buildScheduleTile(
          title: "Elective",
          time: "02:15 - 03:15 PM",
          type: "LECTURE",
          color: Colors.blue,
        ),

        buildScheduleTile(
          title: "Lab",
          time: "03:15 - 05:15 PM",
          type: "ACTIVITY",
          color: Colors.indigo,
        ),
      ],
    );
  }

  // 🔹 Reusable Timetable Tile
  Widget buildScheduleTile({
    required String title,
    required String time,
    required String type,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Container(
          width: 6,
          height: double.infinity,
          color: color,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(time),
        trailing: Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            type,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

class MarksView extends StatelessWidget {
  const MarksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: DataTable(
        columns: const [
          DataColumn(label: Text("Subject")),
          DataColumn(label: Text("CIA1")),
          DataColumn(label: Text("CIA2")),
        ],
        rows: const [
          DataRow(cells: [
            DataCell(Text("Discrete Structures")),
            DataCell(Text("45")),
            DataCell(Text("47")),
          ]),
          DataRow(cells: [
            DataCell(Text("DAA")),
            DataCell(Text("40")),
            DataCell(Text("46")),
          ]),
          DataRow(cells: [
            DataCell(Text("Computer Architecture")),
            DataCell(Text("34")),
            DataCell(Text("41")),
          ]),
          DataRow(cells: [
            DataCell(Text("Elective(OOAD)")),
            DataCell(Text("45")),
            DataCell(Text("41")),
          ]),
          DataRow(cells: [
            DataCell(Text("DBMS")),
            DataCell(Text("44")),
            DataCell(Text("44")),
          ]),

        ],
      ),
    );
  }
}


class EventsView extends StatefulWidget {
  const EventsView({super.key});

  @override
  State<EventsView> createState() => _EventsViewState();
}

class _EventsViewState extends State<EventsView> {
  bool isRegistered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "Campus Events",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // 🔵 Horizontal Event Card
            Card(
              color: Colors.deepPurpleAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    // Left Side Text
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "TECH FEST",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Daksh '26",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    // Right Side Button
                    ElevatedButton(
                      onPressed: isRegistered
                          ? null
                          : () {
                        setState(() {
                          isRegistered = true;
                        });

                        ScaffoldMessenger.of(context)//that shows temporary messages(snack bars)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                "Success! Event registered🎉🎉"),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.indigo,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        isRegistered
                            ? "✅ ADDED"
                            : "REGISTER",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}