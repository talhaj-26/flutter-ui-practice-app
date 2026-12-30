import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp1());
}

class MyApp1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Learning',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 240, 220, 210),

      // AppBar Design
      appBar: AppBar(
        backgroundColor: Color.fromARGB(241, 229, 224, 224),
        title: const Text(
          'Flutter Academy',
          style: TextStyle(
            color: Color.fromARGB(255, 225, 85, 10),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: Icon(
              Icons.notifications,
              color: Color.fromARGB(255, 225, 85, 10),
            ),
          ),
        ],
      ),

      // Body Design
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hello, Developer!👋\n30-11-2026',
              style: TextStyle(
                color: Color.fromARGB(255, 0, 0, 0),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Learn flutter and build modern apps',
              style: TextStyle(color: Color.fromARGB(255, 105, 102, 102)),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Colors.deepPurple,
                    Colors.lightBlue,
                    Colors.deepOrange,
                  ],
                ),
                borderRadius: BorderRadius.circular(10),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your learning progress',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    '5 of 20 lesson completed',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),

                  SizedBox(height: 10),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: const LinearProgressIndicator(
                      value: 0.25,
                      minHeight: 10,
                      backgroundColor: Color.fromARGB(255, 183, 183, 183),
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Keep learning! Your are doing great',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // Categories
            Text(
              'Explore Categories📱',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Row(
              children: [
                categoryCard('Dart', Icons.code, Colors.blue),
                SizedBox(width: 12),

                categoryCard('Widgets', Icons.widgets, Colors.deepOrange),
                SizedBox(width: 12),
              ],
            ),

            SizedBox(height: 15),

            Row(
              children: [
                categoryCard('Layouts', Icons.train, Colors.green),
                SizedBox(width: 12),

                categoryCard('Registration', Icons.people, Colors.red),
                SizedBox(width: 12),
              ],
            ),

            SizedBox(height: 30),
            Text(
              'Start Learning 💻',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(height: 20),

            lessonCard(
              '01',
              'Introduction to Flutter',
              'What is Flutter',
              Icons.flutter_dash,
            ),
            lessonCard('02', 'Dart Programming', 'What is Dart', Icons.code),
            lessonCard(
              '03',
              'Flutter Widgets',
              'What is Widgets',
              Icons.widgets,
            ),
            lessonCard(
              '04',
              'Build your new apps',
              'What is Java',
              Icons.navigation_rounded,
            ),
          ],
        ),
      ),

      // BottomNavigationBar Design
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: Colors.deepOrange),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book, color: Colors.deepOrange),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart, color: Colors.deepOrange),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline, color: Colors.deepOrange),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Category Card
  Widget categoryCard(String title, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(icon, size: 35, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  // Lesson Card
  Widget lessonCard(
    String number,
    String title,
    String subtitle,
    IconData icon,
  ) {
    return Card(
      color: Colors.white,
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepPurple.shade50,
          child: Icon(icon, color: const Color.fromARGB(255, 225, 85, 10)),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () {},
      ),
    );
  }
}
