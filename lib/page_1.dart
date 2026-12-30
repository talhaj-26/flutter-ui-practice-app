import 'package:material_ui/material_ui.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Horizontal Profile Section
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildContainer(
                      'Profile 1',
                      Colors.blue,
                      'assets/images/Male 2.jpg',
                    ),

                    const SizedBox(width: 20),

                    _buildContainer(
                      'Profile 2',
                      Colors.green,
                      'assets/images/Female 3.jpg',
                    ),

                    const SizedBox(width: 20),

                    _buildContainer(
                      'Profile 3',
                      Colors.orange,
                      'assets/images/Male 4.jpg',
                    ),

                    const SizedBox(width: 20),

                    _buildContainer(
                      'Profile 4',
                      Colors.purple,
                      'assets/images/Female 6.jpg',
                    ),

                    const SizedBox(width: 20),

                    _buildContainer(
                      'Profile 5',
                      Colors.red,
                      'assets/images/Male 7.jpg',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Home Page Sections
              _buildHomeSection(context),
              _buildHomeSection(context),
              _buildHomeSection(context),
              _buildHomeSection(context),
              _buildHomeSection(context),
              _buildHomeSection(context),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable Profile Container
  Widget _buildContainer(String title, Color color, String imagePath) {
    return Container(
      width: 150,
      height: 300,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(imagePath, fit: BoxFit.cover),

          // Profile Name Overlay
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              color: Colors.black54,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable Home Section
  Widget _buildHomeSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          const Icon(Icons.home_rounded, size: 100, color: Colors.blue),

          const SizedBox(height: 20),

          const Text(
            'Home Page',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Button clicked!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },

            icon: const Icon(Icons.add_card, color: Colors.white),

            label: const Text('Click on me'),

            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
