import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp3());
}

class MyApp3 extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp3> createState() => _MyApp3State();
}

class _MyApp3State extends State<MyApp3> {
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
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 238, 218),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: const Text(
          'Flutter Academy',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Home'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: Icon(Icons.home_outlined, color: Colors.white),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: Icon(Icons.notifications, color: Colors.white),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: Icon(Icons.person, color: Colors.white),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '01 Text Widgets:',
              style: TextStyle(
                color: Color.fromARGB(255, 67, 67, 67),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),
            const Text(
              'Hello, Developer!👋(01-12-2026)',
              style: TextStyle(
                color: Color.fromARGB(255, 93, 93, 93),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              '02 Container & Decorations:',
              style: TextStyle(
                color: Color.fromARGB(255, 67, 67, 67),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),
            Container(
              height: 70,
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color.fromARGB(255, 243, 54, 239),
                    Color.fromARGB(255, 84, 212, 255),
                  ],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'Learn Flutter and build modern apps',
                style: TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              '03 Icon Categories:',
              style: TextStyle(
                color: Color.fromARGB(255, 67, 67, 67),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.code, color: Colors.blue),
                SizedBox(width: 20),
                Icon(Icons.computer, color: Colors.green),
                SizedBox(width: 20),
                Icon(Icons.phone_android, color: Colors.orange),
                SizedBox(width: 20),
                Icon(Icons.web, color: Colors.purple),
                SizedBox(width: 20),
                Icon(Icons.storage, color: Colors.red),
                SizedBox(width: 20),
                Icon(Icons.security, color: Colors.teal),
                SizedBox(width: 20),
                Icon(Icons.cloud, color: Colors.indigo),
                SizedBox(width: 20),
                Icon(Icons.bug_report, color: Colors.pink),
              ],
            ),
            const SizedBox(height: 25),

            const Text(
              '04 ClipRRect:',
              style: TextStyle(
                color: Color.fromARGB(255, 67, 67, 67),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    height: 100,
                    width: 100,
                    color: Colors.amber,
                    child: const Icon(
                      Icons.android,
                      color: Colors.white,
                      size: 50,
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                ClipOval(
                  child: Container(
                    height: 100,
                    width: 100,
                    color: Colors.lightGreen,
                    child: const Icon(
                      Icons.laptop,
                      color: Colors.white,
                      size: 50,
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                ClipPath(
                  child: Container(
                    height: 100,
                    width: 100,
                    color: Colors.deepPurple,
                    child: const Icon(
                      Icons.code,
                      color: Colors.white,
                      size: 50,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              '05 Button & Progress Indicator:',
              style: TextStyle(
                color: Color.fromARGB(255, 67, 67, 67),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Start Learning'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Start Learning',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Continue'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              '06 Different Types of Button:',
              style: TextStyle(
                color: Color.fromARGB(255, 67, 67, 67),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color.fromARGB(255, 90, 55, 150),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Text Button Pressed'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: const Text('Text Button'),
                ),

                const SizedBox(width: 20),
                FloatingActionButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('FloatingActionButton Pressed'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.train,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                const SizedBox(width: 20),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color.fromARGB(255, 90, 55, 150),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Outlined Button Pressed'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: const Text('Outlined Button'),
                ),
              ],
            ),
                        const SizedBox(height: 25),
            const Text(
              '07 Different Types of Images:',
              style: TextStyle(
                color: Color.fromARGB(255, 67, 67, 67),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  'https://static.vecteezy.com/system/resources/thumbnails/059/839/263/small/white-sports-car-parked-on-a-road-at-sunset-with-glowing-headlights-and-vibrant-sky-photo.jpg',
                  width: 200,
                  height: 200,
                ),
                const SizedBox(width: 20),
                Image.asset(
                  'assets/images/Male 2.jpg',
                  width: 150,
                  height: 150,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
