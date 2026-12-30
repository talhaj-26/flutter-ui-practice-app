import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class FormDesign extends StatefulWidget {
  const FormDesign({super.key});

  @override
  State<FormDesign> createState() => _FormDesignState();
}

class _FormDesignState extends State<FormDesign> {
  //Form Key
  final formKey = GlobalKey<FormState>();

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();
  final priceController = TextEditingController();
  final signedNumberController = TextEditingController();
  final urlController = TextEditingController();
  final addressController = TextEditingController();
  final dateTimeController = TextEditingController();

  // Other input values
  String gender = 'Male';
  String country = 'Bangladesh';
  String course = 'Flutter';

  bool acceptTerms = false;
  bool subscribe = false;
  bool showPassword = false;

  double rating = 3;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  // File picker
  PlatformFile? selectedFile;

  // Image picker
  XFile? selectedImage;
  Uint8List? selectedImageBytes;

  final ImagePicker imagePicker = ImagePicker();

  // Premium theme colors
  static const Color _primary = Color(0xFF5B4BDB);
  static const Color _secondary = Color(0xFF8B5CF6);
  static const Color _ink = Color(0xFF18213A);
  static const Color _muted = Color(0xFF718096);

  // Common Widgets
  Widget sectionTitle(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F1FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE7E2FF)),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [_primary, _secondary]),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.tune_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: _ink,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SizedBox for spacing
  Widget space([double height = 20]) {
    return SizedBox(height: height);
  }

  // TextFormField with validation
  Widget textField({
    required String label,
    required TextEditingController controller,
    required TextInputType keyboardType,
    IconData? icon,
    String? hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, color: _primary) : null,
        filled: true,
        fillColor: const Color(0xFFF8F9FD),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE5E9F2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE5E9F2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.6),
        ),
      ),
      maxLines: maxLines,
      validator: validator,
    );
  }

  Widget _pageHeader() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF332A86), Color(0xFF6556E8), Color(0xFF9B6DFA)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: _primary.withValues(alpha: 0.24),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.22),
                  ),
                ),
                child: const Icon(
                  Icons.assignment_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'FLUTTER UI',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Build your profile',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              height: 1.15,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Complete the details below to submit your information.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.82),
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Icon(
                Icons.verified_user_rounded,
                color: Color(0xFFC9F7E8),
                size: 16,
              ),
              const SizedBox(width: 7),
              Text(
                'Your information is handled securely',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // DATE PICKER
  Future<void> pickDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1970),
      lastDate: DateTime(2070),
    );

    if (date != null && mounted) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  // TIME PICKER
  Future<void> pickTime() async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );

    if (time != null && mounted) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  // FILE PICKER
  Future<void> pickFile() async {
    try {
      // New API: pickFiles() returns a PlatformFile object
      final PlatformFile? file = await FilePicker.pickFile(type: FileType.any);

      if (file == null || !mounted) {
        return;
      }

      setState(() {
        selectedFile = file;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('File picking failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // IMAGE PICKER - GALLERY
  Future<void> pickImage() async {
    try {
      final XFile? image = await imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) return;

      // Read image bytes for preview.
      final Uint8List bytes = await image.readAsBytes();

      if (!mounted) return;

      setState(() {
        selectedImage = image;
        selectedImageBytes = bytes;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Gallery error: $e')));
    }
  }

  // Take Photo using Camera
  Future<void> takePhoto() async {
    try {
      final XFile? image = await imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (image == null) return;

      final Uint8List bytes = await image.readAsBytes();

      if (!mounted) return;

      setState(() {
        selectedImage = image;
        selectedImageBytes = bytes;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Camera error: $e')));
    }
  }

  // ======================================================
  // REMOVE SELECTED FILE
  // ======================================================

  void removeFile() {
    setState(() {
      selectedFile = null;
    });
  }

  // ======================================================
  // REMOVE SELECTED IMAGE
  // ======================================================

  void removeImage() {
    setState(() {
      selectedImage = null;
      selectedImageBytes = null;
    });
  }

  // ======================================================
  // SUBMIT FORM
  // ======================================================

  void submitForm() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (!acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please accept Terms & Conditions')),
      );
      return;
    }

    // Do not display or print the password.
    final int? fileSize = selectedFile?.lengthSync();

    final String result =
        '''
PERSONAL INFORMATION

Name: ${nameController.text}
Email: ${emailController.text}
Phone: ${phoneController.text}
Age: ${ageController.text}
Price: ${priceController.text}
Signed Number: ${signedNumberController.text}
Website: ${urlController.text}
Address: ${addressController.text}
Date/Time Text: ${dateTimeController.text}

OTHER INFORMATION

Gender: $gender
Country: $country
Course: $course

OPTIONS

Accept Terms: $acceptTerms
Subscribe: $subscribe
Rating: ${rating.toInt()}

DATE & TIME

Date: ${selectedDate == null ? 'Not selected' : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'}

Time: ${selectedTime == null ? 'Not selected' : selectedTime!.format(context)}

FILE

File: ${selectedFile?.name ?? 'Not selected'}
File Size: ${fileSize == null ? 'Unknown' : '$fileSize bytes'}

IMAGE

Image: ${selectedImage?.name ?? 'Not selected'}
''';

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Form Submitted'),
          content: SingleChildScrollView(child: Text(result)),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // ======================================================
  // DISPOSE CONTROLLERS
  // ======================================================

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    ageController.dispose();
    priceController.dispose();
    signedNumberController.dispose();
    urlController.dispose();
    addressController.dispose();
    dateTimeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: Theme.of(context).colorScheme
            .copyWith(primary: _primary, secondary: _secondary),
        scaffoldBackgroundColor: const Color(0xFFF4F6FC),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8F9FD),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 17,
          ),
          labelStyle: const TextStyle(color: _muted, fontSize: 13),
          hintStyle: const TextStyle(color: Color(0xFFA0A8B8), fontSize: 13),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE5E9F2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE5E9F2)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _primary, width: 1.6),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF332A86),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        dividerTheme: const DividerThemeData(
          color: Color(0xFFE9ECF4),
          thickness: 1,
          space: 36,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _primary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: _primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        checkboxTheme: CheckboxThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          fillColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected) ? _primary : null,
          ),
        ),
        radioTheme: RadioThemeData(
          fillColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? _primary : _muted,
          ),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? Colors.white : null,
          ),
          trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? _primary.withValues(alpha: 0.55)
                : null,
          ),
        ),
        sliderTheme: SliderThemeData(
          activeTrackColor: _primary,
          thumbColor: _primary,
          overlayColor: _primary.withValues(alpha: 0.12),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Input Form'),
          flexibleSpace: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF332A86), Color(0xFF6556E8)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
        ),

        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF2F4FF), Color(0xFFF8FAFF), Color(0xFFF1F4FA)],
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                _pageHeader(),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFE9ECF5)),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF26345A).withValues(alpha: 0.06),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Form(
                    key: formKey,

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        // ==========================================
                        // 1. TEXT INPUT TYPES
                        // ==========================================

                        sectionTitle('1. Text Input Types'),
                        space(),

                        textField(
                          label: 'Full Name',
                          controller: nameController,
                          keyboardType: TextInputType.name,
                          icon: Icons.person,
                          hint: 'Enter your name',
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                        space(),

                        textField(
                          label: 'Email Address',
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          icon: Icons.email,
                          validator: (value) {
                            final email = value?.trim() ?? '';

                            if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                                .hasMatch(email)) {
                              return 'Enter a valid email';
                            }

                            return null;
                          },
                        ),
                        space(),

                        TextFormField(
                          controller: passwordController,
                          obscureText: !showPassword,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                showPassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  showPassword = !showPassword;
                                });
                              },
                            ),
                            border: const OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.length < 6) {
                              return 'Minimum 6 characters required';
                            }
                            return null;
                          },
                        ),
                        space(),

                        textField(
                          label: 'Phone Number',
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          icon: Icons.phone,
                        ),
                        space(),

                        textField(
                          label: 'Age (Integer)',
                          controller: ageController,
                          keyboardType: TextInputType.number,
                          icon: Icons.numbers,
                        ),
                        space(),

                        textField(
                          label: 'Price (Decimal)',
                          controller: priceController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          icon: Icons.attach_money,
                        ),
                        space(),

                        textField(
                          label: 'Signed Number (+ / -)',
                          controller: signedNumberController,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                            decimal: true,
                          ),
                          icon: Icons.calculate,
                        ),
                        space(),

                        TextFormField(
                          keyboardType: TextInputType.name,
                          decoration: InputDecoration(
                            labelText: 'Person Name Keyboard',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        space(),

                        TextFormField(
                          keyboardType: TextInputType.streetAddress,
                          decoration: InputDecoration(
                            labelText: 'Street Address Keyboard',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        space(),

                        textField(
                          label: 'Website URL',
                          controller: urlController,
                          keyboardType: TextInputType.url,
                          icon: Icons.language,
                          hint: 'https://example.com',
                        ),
                        space(),

                        textField(
                          label: 'Date / Time Text',
                          controller: dateTimeController,
                          keyboardType: TextInputType.datetime,
                          icon: Icons.calendar_month,
                          hint: 'DD/MM/YYYY',
                        ),
                        space(),

                        textField(
                          label: 'Address / Description',
                          controller: addressController,
                          keyboardType: TextInputType.multiline,
                          maxLines: 3,
                        ),

                        // ==========================================
                        // 2. DROPDOWNS
                        // ==========================================
                        const Divider(height: 40),

                        sectionTitle('2. Dropdown Input'),
                        space(),

                        DropdownButtonFormField<String>(
                          initialValue: country,
                          decoration: const InputDecoration(
                            labelText: 'Select Country',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Bangladesh',
                              child: Text('Bangladesh'),
                            ),
                            DropdownMenuItem(
                              value: 'India',
                              child: Text('India'),
                            ),
                            DropdownMenuItem(value: 'USA', child: Text('USA')),
                            DropdownMenuItem(value: 'UK', child: Text('UK')),
                            DropdownMenuItem(
                              value: 'Canada',
                              child: Text('Canada'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                country = value;
                              });
                            }
                          },
                        ),
                        space(),

                        DropdownButtonFormField<String>(
                          initialValue: course,
                          decoration: const InputDecoration(
                            labelText: 'Select Course',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Flutter',
                              child: Text('Flutter'),
                            ),
                            DropdownMenuItem(
                              value: 'Java',
                              child: Text('Java'),
                            ),
                            DropdownMenuItem(
                              value: 'Python',
                              child: Text('Python'),
                            ),
                            DropdownMenuItem(
                              value: 'Angular',
                              child: Text('Angular'),
                            ),
                            DropdownMenuItem(value: 'PHP', child: Text('PHP')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                course = value;
                              });
                            }
                          },
                        ),

                        // ==========================================
                        // 3. RADIO BUTTONS
                        // ==========================================
                        const Divider(height: 40),

                        sectionTitle('3. Radio Button'),

                        RadioListTile<String>(
                          title: const Text('Male'),
                          value: 'Male',
                          groupValue: gender,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                gender = value;
                              });
                            }
                          },
                        ),

                        RadioListTile<String>(
                          title: const Text('Female'),
                          value: 'Female',
                          groupValue: gender,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                gender = value;
                              });
                            }
                          },
                        ),

                        RadioListTile<String>(
                          title: const Text('Other'),
                          value: 'Other',
                          groupValue: gender,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                gender = value;
                              });
                            }
                          },
                        ),

                        // ==========================================
                        // 4. CHECKBOX
                        // ==========================================
                        const Divider(height: 30),

                        sectionTitle('4. Checkbox'),

                        CheckboxListTile(
                          title: const Text('Accept Terms & Conditions'),
                          value: acceptTerms,
                          onChanged: (value) {
                            setState(() {
                              acceptTerms = value ?? false;
                            });
                          },
                        ),

                        // ==========================================
                        // 5. SWITCH
                        // ==========================================
                        const Divider(height: 20),

                        sectionTitle('5. Switch'),

                        SwitchListTile(
                          title: const Text('Subscribe to Newsletter'),
                          value: subscribe,
                          onChanged: (value) {
                            setState(() {
                              subscribe = value;
                            });
                          },
                        ),

                        // ==========================================
                        // 6. SLIDER
                        // ==========================================
                        const Divider(height: 20),

                        sectionTitle('6. Slider'),

                        Text('Rating: ${rating.toInt()} / 5'),

                        Slider(
                          value: rating,
                          min: 1,
                          max: 5,
                          divisions: 4,
                          label: rating.toInt().toString(),
                          onChanged: (value) {
                            setState(() {
                              rating = value;
                            });
                          },
                        ),

                        // ==========================================
                        // 7. DATE PICKER
                        // ==========================================
                        const Divider(height: 20),

                        sectionTitle('7. Date Picker'),

                        ListTile(
                          leading: const Icon(Icons.calendar_month),
                          title: Text(
                            selectedDate == null
                                ? 'Select Date'
                                : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                          ),
                          trailing: const Icon(Icons.arrow_forward),
                          onTap: pickDate,
                        ),

                        // ==========================================
                        // 8. TIME PICKER
                        // ==========================================
                        const Divider(height: 20),

                        sectionTitle('8. Time Picker'),

                        ListTile(
                          leading: const Icon(Icons.access_time),
                          title: Text(
                            selectedTime == null
                                ? 'Select Time'
                                : selectedTime!.format(context),
                          ),
                          trailing: const Icon(Icons.arrow_forward),
                          onTap: pickTime,
                        ),

                        // ==========================================
                        // 9. FILE PICKER
                        // ==========================================
                        const Divider(height: 35),

                        sectionTitle('9. File Picker'),
                        space(10),

                        ElevatedButton.icon(
                          onPressed: pickFile,
                          icon: const Icon(Icons.attach_file),
                          label: const Text('Choose Any File'),
                        ),

                        if (selectedFile != null)
                          ListTile(
                            leading: const Icon(
                              Icons.insert_drive_file,
                              color: Colors.blue,
                            ),
                            title: Text(selectedFile!.name),
                            subtitle: Text(
                              selectedFile!.lengthSync() == null
                                  ? 'File size unavailable'
                                  : '${selectedFile!.lengthSync()} bytes',
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: removeFile,
                            ),
                          ),

                        // ==========================================
                        // 10. IMAGE PICKER
                        // ==========================================
                        const Divider(height: 35),

                        sectionTitle('10. Image Picker'),
                        space(10),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: pickImage,
                            icon: const Icon(Icons.photo),
                            label: const Text('Choose Image from Gallery'),
                          ),
                        ),

                        space(10),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: takePhoto,
                            icon: const Icon(Icons.camera_alt),
                            label: const Text('Take Photo with Camera'),
                          ),
                        ),

                        space(),

                        if (selectedImage != null && selectedImageBytes != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Selected Image:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),

                              space(10),

                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.memory(
                                  selectedImageBytes!,
                                  height: 180,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      height: 180,
                                      color: Colors.grey.shade200,
                                      alignment: Alignment.center,
                                      child: const Text('Could not load image'),
                                    );
                                  },
                                ),
                              ),

                              space(5),

                              Text(selectedImage!.name),

                              TextButton.icon(
                                onPressed: removeImage,
                                icon: const Icon(Icons.delete),
                                label: const Text('Remove Image'),
                              ),
                            ],
                          ),

                        // ==========================================
                        // 11. SUBMIT BUTTON
                        // ==========================================
                        space(30),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: submitForm,
                            icon: const Icon(Icons.send),
                            label: const Text('Submit Form'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.all(16),
                            ),
                          ),
                        ),

                        space(30),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
