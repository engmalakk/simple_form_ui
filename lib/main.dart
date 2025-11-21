import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Complete Form Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CompleteFormPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CompleteFormPage extends StatefulWidget {
  const CompleteFormPage({super.key});

  @override
  State<CompleteFormPage> createState() => _CompleteFormPageState();
}

class _CompleteFormPageState extends State<CompleteFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  // Dropdown variables
  String? selectedGender;
  String? selectedCountry;
  String? selectedExperienceLevel;

  // Date & Time
  DateTime? birthDate;
  TimeOfDay? preferredTime;

  // Sliders
  double satisfactionRating = 3.0;
  double progressLevel = 50.0;
  RangeValues budgetRange = const RangeValues(20, 80);

  // Skills Selection
  final List<String> skillsList = [
    'Flutter',
    'Dart',
    'Firebase',
    'API Integration',
    'State Management',
    'UI/UX Design',
    'Testing',
  ];
  final Set<String> selectedSkills = {};

  // Fixed dropdown values
  final List<String> genders = ['Male', 'Female', 'Other'];
  final List<String> countries = [
    'USA',
    'Canada',
    'UK',
    'Germany',
    'France',
    'Other'
  ];
  final List<String> experienceLevels = [
    'Beginner',
    'Intermediate',
    'Advanced',
  ];

  // Methods for picking date and time
  Future<void> pickBirthDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: birthDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        birthDate = pickedDate;
      });
    }
  }

  Future<void> pickPreferredTime() async {
    final TimeOfDay? pickedTime =
    await showTimePicker(context: context, initialTime: preferredTime ?? TimeOfDay.now());
    if (pickedTime != null) {
      setState(() {
        preferredTime = pickedTime;
      });
    }
  }

  String getFormattedDate() {
    if (birthDate == null) return "Birth Date";
    return '${birthDate!.year}-${birthDate!.month.toString().padLeft(2, '0')}-${birthDate!.day.toString().padLeft(2, '0')}';
  }

  String getFormattedTime() {
    if (preferredTime == null) return "Preferred Time";
    return preferredTime!.format(context);
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      if (selectedGender == null || selectedCountry == null || selectedExperienceLevel == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select gender, country, and experience level.')),
        );
        return;
      }

      print('Full Name: ${fullNameController.text}');
      print('Email Address: ${emailController.text}');
      print('Password: ${passwordController.text}');
      print('Phone Number: ${phoneController.text}');
      print('Age: ${ageController.text}');
      print('Gender: $selectedGender');
      print('Country: $selectedCountry');
      print('Birth Date: ${getFormattedDate()}');
      print('Preferred Time: ${getFormattedTime()}');
      print('Experience Level: $selectedExperienceLevel');
      print('Skills: ${selectedSkills.join(', ')}');
      print('Bio/Description: ${bioController.text}');
      print('Satisfaction Rating: ${satisfactionRating.toStringAsFixed(1)}');
      print('Progress Level: ${progressLevel.round()}%');
      print('Budget Range: \$${budgetRange.start.round()} - \$${budgetRange.end.round()}');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Validation passed! Check console output.')),
      );
    }
  }

  Widget buildSkillChip(String skill) {
    final bool isSelected = selectedSkills.contains(skill);

    return ChoiceChip(
      label: Text(skill),
      selected: isSelected,
      onSelected: (bool selected) {
        setState(() {
          if (selected) {
            selectedSkills.add(skill);
          } else {
            selectedSkills.remove(skill);
          }
        });
      },
    );
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    ageController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void resetForm() {
    _formKey.currentState?.reset();
    fullNameController.clear();
    emailController.clear();
    passwordController.clear();
    phoneController.clear();
    ageController.clear();
    bioController.clear();

    setState(() {
      selectedGender = null;
      selectedCountry = null;
      selectedExperienceLevel = null;
      birthDate = null;
      preferredTime = null;
      satisfactionRating = 3.0;
      progressLevel = 50.0;
      budgetRange = const RangeValues(20, 80);
      selectedSkills.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Form Example'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: resetForm,
            tooltip: 'Reset Form',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section: Personal Information
              Text(
                'Personal Information',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: fullNameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name *',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                (value == null || value.isEmpty) ? 'Please enter your full name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address *',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email address';
                  }
                  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  if (!emailRegex.hasMatch(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password *',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) =>
                (value == null || value.isEmpty) ? 'Please enter your password' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: ageController,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  prefixIcon: Icon(Icons.cake),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),

              // Section: Demographics
              Text(
                'Demographics',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedGender,
                decoration: const InputDecoration(
                  labelText: 'Select your gender',
                  prefixIcon: Icon(Icons.transgender),
                  border: OutlineInputBorder(),
                ),
                items: genders
                    .map((gender) => DropdownMenuItem(value: gender, child: Text(gender)))
                    .toList(),
                onChanged: (newVal) {
                  setState(() {
                    selectedGender = newVal;
                  });
                },
                validator: (value) => value == null ? 'Please select your gender' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedCountry,
                decoration: const InputDecoration(
                  labelText: 'Select your country',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(),
                ),
                items: countries
                    .map((country) => DropdownMenuItem(value: country, child: Text(country)))
                    .toList(),
                onChanged: (newVal) {
                  setState(() {
                    selectedCountry = newVal;
                  });
                },
                validator: (value) => value == null ? 'Please select your country' : null,
              ),
              const SizedBox(height: 20),

              // Section: Date & Time
              Text(
                'Date & Time',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.calendar_today),
                      label: Text(getFormattedDate()),
                      onPressed: pickBirthDate,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.access_time),
                      label: Text(getFormattedTime()),
                      onPressed: pickPreferredTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Section: Skills & Experience
              Text(
                'Skills & Experience',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedExperienceLevel,
                decoration: const InputDecoration(
                  labelText: 'Select your experience level',
                  prefixIcon: Icon(Icons.work),
                  border: OutlineInputBorder(),
                ),
                items: experienceLevels
                    .map((level) => DropdownMenuItem(value: level, child: Text(level)))
                    .toList(),
                onChanged: (newVal) {
                  setState(() {
                    selectedExperienceLevel = newVal;
                  });
                },
                validator: (value) =>
                value == null ? 'Please select your experience level' : null,
              ),
              const SizedBox(height: 12),
              const Text('Select Your Skills:'),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: skillsList.map(buildSkillChip).toList(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: bioController,
                decoration: const InputDecoration(
                  labelText: 'Bio/Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 20),

              // Section: Ratings & Preferences
              Text(
                'Ratings & Preferences',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700),
              ),
              const SizedBox(height: 8),
              Text('Satisfaction Rating: ${satisfactionRating.toStringAsFixed(1)}'),
              Slider(
                value: satisfactionRating,
                min: 1,
                max: 5,
                divisions: 4,
                label: satisfactionRating.toStringAsFixed(1),
                onChanged: (value) {
                  setState(() {
                    satisfactionRating = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              Text('Progress Level: ${progressLevel.round()}%'),
              Slider(
                value: progressLevel,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${progressLevel.round()}%',
                onChanged: (value) {
                  setState(() {
                    progressLevel = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              Text(
                  'Budget Range: \$${budgetRange.start.round()} - \$${budgetRange.end.round()}'),
              RangeSlider(
                values: budgetRange,
                min: 0,
                max: 100,
                divisions: 100,
                labels: RangeLabels(
                  '\$${budgetRange.start.round()}',
                  '\$${budgetRange.end.round()}',
                ),
                onChanged: (values) {
                  setState(() {
                    budgetRange = values;
                  });
                },
              ),
              const SizedBox(height: 20),

              // Submit Button
              Center(
                child: ElevatedButton(
                  onPressed: submitForm,
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}