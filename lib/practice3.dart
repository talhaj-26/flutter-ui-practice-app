import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp4());
}

//StateLessWidget
class MyApp4 extends StatelessWidget {
  const MyApp4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      home: HomePage(),
    );
  }
}

//SateFullWidget
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final passController = TextEditingController();

  int selectedRadio = 0;
  int dropdownValue = 1;
  double sliderValue = 0.0;
  bool isPasswordVisible = false;
  bool isChecked = false;
  bool isSwitched = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 228, 214),
      appBar: AppBar(title: const Text('Home')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              color: Colors.white,
              elevation: 9,
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Your Name',
                        hintText: 'Enter your name',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: phoneController,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        hintText: 'Enter your phone number',
                        prefixIcon: Icon(Icons.phone),
                        border: UnderlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: addressController,
                      decoration: const InputDecoration(
                        labelText: 'Address',
                        hintText: 'Enter your address',
                        prefixIcon: Icon(Icons.home),
                        border: InputBorder.none,
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: cityController,
                      decoration: const InputDecoration(
                        labelText: 'City',
                        hintText: 'Enter your city',
                        prefixIcon: Icon(Icons.location_city),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 217, 82, 15),
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 25, 149, 225),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: emailController,
                      decoration: const InputDecoration(
                        labelText: 'E-mail',
                        hintText: 'Enter your e-mail',
                        prefixIcon: Icon(Icons.email),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 217, 15, 177),
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 39, 210, 12),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(30)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: passController,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                        ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Submission successful for Name: ${nameController.text}, Email: ${emailController.text}, Phone: ${phoneController.text}, Address: ${addressController.text}, City: ${cityController.text}',
                            ),
                          ),
                        );
                      },
                      child: const Text('Submit'),
                    ),
                  ],
                ),
              ),
            ),
            CheckboxListTile(
              title: const Text('02: Accept Terms and Conditions'),
              value: isChecked,
              activeColor: Colors.green,
              onChanged: (bool? value) {
                setState(() {
                  isChecked = value ?? false;
                });
              },
            ),

            SizedBox(height: 20),
            SwitchListTile(
              title: const Text('03: Enable Notifications'),
              value: isSwitched,
              activeThumbColor: Colors.blue,
              onChanged: (bool? value) {
                setState(() {
                  isSwitched = value ?? false;
                });
              },
            ),

            SizedBox(height: 20),
            const Text('04: Select Gender'),
            const Text('Please select your gender'),
            RadioListTile<int>(
              value: 1,
              title: const Text('Male'),
              groupValue: selectedRadio,
              onChanged: (int? value) {
                setState(() {
                  selectedRadio = value ?? 0;
                });
              },
            ),
            RadioListTile<int>(
              title: const Text('Female'),
              value: 2,
              groupValue: selectedRadio,
              onChanged: (int? value) {
                setState(() {
                  selectedRadio = value ?? 0;
                });
              },
            ),
            RadioListTile<int>(
              title: const Text('Other'),
              value: 3,
              groupValue: selectedRadio,
              onChanged: (int? value) {
                setState(() {
                  selectedRadio = value ?? 0;
                });
              },
            ),
            SizedBox(height: 20),
            Slider(
              value: sliderValue,
              min: 0,
              max: 100,
              divisions: 10,
              label: sliderValue.round().toString(),
              onChanged: (double value) {
                setState(() {
                  sliderValue = value;
                });
              },
            ),

            SizedBox(height: 20),
            DropdownButton<int>(
              value: dropdownValue,
              onChanged: (int? value) {
                setState(() {
                  dropdownValue = value ?? 0;
                });
              },
              items: const [
                DropdownMenuItem<int>(value: 1, child: Text('Select Option')),
                DropdownMenuItem<int>(value: 2, child: Text('Java')),
                DropdownMenuItem<int>(value: 3, child: Text('PostgreSQL')),
                DropdownMenuItem<int>(value: 4, child: Text('Flutter')),
                DropdownMenuItem<int>(value: 5, child: Text('Dart')),
              ],
            ),

            SizedBox(height: 20),
            Card(
              child: Column(
                children: [
                  const Text('05: Row Example'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      Icon(Icons.home, size: 50, color: Colors.blue),
                      Icon(Icons.favorite, size: 50, color: Colors.red),
                      Icon(Icons.settings, size: 50, color: Colors.green),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          height: 55,
                          color: Colors.blue,
                          alignment: Alignment.center,
                          child: const Text(
                            'Expanded 1',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: 55,
                          color: Colors.red,
                          alignment: Alignment.center,
                          child: const Text(
                            'Expanded 2',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: 55,
                          color: Colors.green,
                          alignment: Alignment.center,
                          child: const Text(
                            'Expanded 3',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
