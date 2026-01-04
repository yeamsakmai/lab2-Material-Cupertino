import 'package:flutter/material.dart';

// Helper function for the task list
Widget _buildTaskCard(
  String title,
  String deadline,
  String grammar,
  int gDone,
  int gTotal,
  String task,
  int tDone,
  int tTotal,
) {
  double progress = ((gDone / gTotal) + (tDone / tTotal)) / 2;

  return Card(
    color: Colors.yellow,
    margin: const EdgeInsets.symmetric(vertical: 8),
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text("Deadline: $deadline"),
            ],
          ),
          const SizedBox(height: 5),
          Text("• Grammar: $grammar   $gDone/$gTotal"),
          Text("• Task: $task   $tDone/$tTotal"),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: progress,
            color: progress == 1.0 ? Colors.green : Colors.blue,
            backgroundColor: Colors.black26,
          ),
          const SizedBox(height: 5),
          Text(
            progress == 1.0
                ? "100% Completed"
                : "${(progress * 100).toInt()}% Completed",
            style: TextStyle(
              color: progress == 1.0 ? Colors.green : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}

// Helper function for the image cards in the 'Task' tab
Widget _buildCategory(String title) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 10.0, top: 10.0, bottom: 10.0),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 5,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              child: Container(
                width: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                    image: AssetImage(
                        'assets/images/istockphoto-1317983109-612x612.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ],
  );
}

// Helper function for the grammar screen
Widget _buildGrammarCard(String title, int completed, int total) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
    decoration: BoxDecoration(
      color: Colors.grey[900],
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          '$completed/$total',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

// Helper function for the 'Favorites' grid
Widget _buildFavoriteGridCard() {
  return Card(
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    child: Stack(
      alignment: Alignment.bottomLeft,
      children: [
        Ink.image(
          image:
              const AssetImage('assets/images/how-to-keep-track-of-tasks.jpeg'),
          fit: BoxFit.cover,
          child: InkWell(
            onTap: () {},
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Vocabulary',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                '100',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// --- Stateful HomeScreen to manage tab state ---
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Content for each tab
  late final List<Widget> _topTabScreens = [
    // Your plan
    Padding(
      padding: const EdgeInsets.all(10),
      child: ListView(
        children: [
          const SizedBox(height: 20),
          const Text("Level A2",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildTaskCard("Lesson 1", "02/9/2025", "Conjunctions and articles",
              8, 8, "Travel and Vacation", 4, 4),
          _buildTaskCard("Task 2", "03/9/2025", "Present Perfect", 5, 8,
              "Travel and Vacation", 2, 5),
          _buildTaskCard("Task 3", "04/9/2025", "Present Continuous", 8, 8,
              "Travel and Vacation", 4, 4),
          _buildTaskCard("Task 4", "06/9/2025", "Conjunctions and articles", 8,
              8, "Travel and Vacation", 4, 4),
          _buildTaskCard("Task 5", "10/9/2025", "Future Tense", 6, 8,
              "Travel and Vacation", 3, 5),
        ],
      ),
    ),

    // Task tab
    ListView(
      children: [
        _buildCategory("Travel and Recreation"),
        _buildCategory("Sport and Fitness"),
        _buildCategory("Hobbies and leisure"),
        _buildCategory("Nature"),
        _buildCategory("Game"),
      ],
    ),

    // Grammar tab
    ListView(
      padding: const EdgeInsets.symmetric(vertical: 10),
      children: List.generate(
          10, (_) => _buildGrammarCard("Present Continuous", 0, 7)),
    ),

    // Favorites tab
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children: List.generate(10, (index) => _buildFavoriteGridCard()),
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _topTabScreens.length,
      vsync: this,
      initialIndex: 0, // Top tabs start at "Your plan"
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: TextField(
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: "Search",
            hintStyle: const TextStyle(color: Colors.white54),
            prefixIcon: const Icon(Icons.search, color: Colors.white),
            filled: true,
            fillColor: Colors.grey[900],
            contentPadding: const EdgeInsets.all(0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.yellow,
          tabs: const [
            Tab(child: Text("Your plan")),
            Tab(child: Text("Task")),
            Tab(child: Text("Grammar")),
            Tab(child: Text("Favorites")),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _topTabScreens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: const Color.fromARGB(255, 218, 196, 1),
        unselectedItemColor: Colors.white,
        currentIndex: 0, // Fixed bottom bar index
        onTap: (index) {
          // Optional: handle bottom nav clicks separately
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.school), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
