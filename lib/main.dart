import 'package:flutter/material.dart';


void main() {
  runApp(const CompleteFormApp());
}


class CompleteFormApp extends StatelessWidget {
  const CompleteFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Complete Form Example',
      theme: ThemeData(

        primarySwatch: Colors.blue,
      ),

      home: const CompleteFormScreen(),
    );
  }
}

class CompleteFormScreen extends StatefulWidget {
  const CompleteFormScreen({super.key});

  @override
  State<CompleteFormScreen> createState() => _CompleteFormScreenState();
}

class _CompleteFormScreenState extends State<CompleteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String? fullName;
  String? email;
  String? password;
  String? phoneNumber;
  int? age;
  double satisfactionRating = 3.0;
  double progressLevel = 0.5;
  RangeValues budgetRange = const RangeValues(20, 80);
  bool subscribeToNewsletter = false;
  bool agreeToTerms = false;
  String? selectedGender;
  String? selectedCountry;
  DateTime? birthDate;
  TimeOfDay? preferredTime;
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      print('================= FORM SUBMITTED DATA =================');
      print('Full Name: $fullName');
      print('Email: $email');
      print('Password: $password');
      print('Phone Number: $phoneNumber');
      print('Age: $age');
      print('Satisfaction Rating: $satisfactionRating');
      print('Progress Level: ${(progressLevel * 100).toInt()}%');
      print('Budget Range: \$${budgetRange.start.round()} - \$${budgetRange.end.round()}');
      print('Subscribe to Newsletter: $subscribeToNewsletter');
      print('Agree to Terms: $agreeToTerms');
      print('Selected Gender: $selectedGender');
      print('Selected Country: $selectedCountry');
      print('Birth Date: ${birthDate?.toIso8601String() ?? 'N/A'}');
      print('Preferred Time: ${preferredTime?.format(context) ?? 'N/A'}');
      print('======================================================');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form Submitted! Check the Debug Console.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Form Example'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _buildSectionTitle('Personal Information'),
              _buildTextField(
                label: 'Full Name',
                hint: 'Please enter your name',
                icon: Icons.person,
                onSaved: (value) => fullName = value,
              ),
              _buildTextField(
                label: 'Email Address *',
                hint: 'Please enter your email',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                onSaved: (value) => email = value,
              ),
              _buildTextField(
                label: 'Password *',
                hint: 'Please enter a password',
                icon: Icons.lock,
                obscureText: true,
                onSaved: (value) => password = value,
              ),
              _buildTextField(
                label: 'Phone Number',
                hint: '',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                onSaved: (value) => phoneNumber = value,
              ),
              _buildTextField(
                label: 'Age',
                hint: '',
                icon: Icons.person_outline,
                keyboardType: TextInputType.number,
                onSaved: (value) => age = int.tryParse(value ?? ''),
              ),
              _buildSectionTitle('Demographics'),
              _buildDropdownField(
                label: 'Select your gender',
                value: selectedGender,
                items: ['Male', 'Female', 'Other'],
                onChanged: (value) => setState(() => selectedGender = value),
              ),
              _buildDropdownField(
                label: 'Select your country',
                value: selectedCountry,
                items: ['USA', 'Canada', 'UK', 'Saudi Arabia', 'Egypt'],
                onChanged: (value) => setState(() => selectedCountry = value),
              ),
              _buildSectionTitle('Ratings & Preferences'),
              Text('Satisfaction Rating: ${satisfactionRating.toStringAsFixed(1)}'),
              Slider(
                value: satisfactionRating,
                min: 1,
                max: 5,
                divisions: 8,
                label: satisfactionRating.toStringAsFixed(1),
                onChanged: (double value) {
                  setState(() {
                    satisfactionRating = value;
                  });
                },
              ),

              // 2. شريط مستوى التقدم (Progress Level)
              Text('Progress Level: ${(progressLevel * 100).toInt()}%'),
              Slider(
                value: progressLevel,
                min: 0.0,
                max: 1.0,
                divisions: 10,
                label: '${(progressLevel * 100).toInt()}%',
                onChanged: (double value) {
                  setState(() {
                    progressLevel = value;
                  });
                },
              ),

              Text('Budget Range: \$${budgetRange.start.round()} - \$${budgetRange.end.round()}'),
              RangeSlider(
                values: budgetRange,
                min: 0,
                max: 100,
                divisions: 10,
                labels: RangeLabels(
                  '\$${budgetRange.start.round()}',
                  '\$${budgetRange.end.round()}',
                ),
                onChanged: (RangeValues values) {
                  setState(() {
                    budgetRange = values;
                  });
                },
              ),
              const Divider(),

              Row(
                children: [
                  const Icon(Icons.notifications),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text('Subscribe to Newsletter\nReceive updates and promotions'),
                  ),
                  Switch(
                    value: subscribeToNewsletter,
                    onChanged: (bool value) {
                      setState(() {
                        subscribeToNewsletter = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // 5. مربع الموافقة (Checkbox)
              Row(
                children: [
                  Checkbox(
                    value: agreeToTerms,
                    onChanged: (bool? value) {
                      setState(() {
                        agreeToTerms = value ?? false;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                        'I agree to the Terms and Conditions\nYou must agree to proceed'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildSectionTitle('Date & Time'),
              _buildDateTile(
                context,
                label: 'Birth Date',
                icon: Icons.calendar_today,
                dateValue: birthDate,
                onDateSelected: (date) => setState(() => birthDate = date),
              ),
              _buildTimeTile(
                context,
                label: 'Preferred Time',
                icon: Icons.access_time,
                timeValue: preferredTime,
                onTimeSelected: (time) => setState(() => preferredTime = time),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('Submit Form', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    _formKey.currentState!.reset();
                    setState(() {
                      satisfactionRating = 3.0;
                      progressLevel = 0.5;
                      budgetRange = const RangeValues(20, 80);
                      subscribeToNewsletter = false;
                      agreeToTerms = false;
                      birthDate = null;
                      preferredTime = null;
                      selectedGender = null;
                      selectedCountry = null;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('Reset Form', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    required Function(String? value) onSaved,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(icon),
        ),
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: (value) {
          if (label.contains('*') && (value == null || value.isEmpty)) {
            return 'This field is required.';
          }
          return null;
        },
        onSaved: onSaved,
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String? value) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        value: value,
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
        onSaved: onChanged,
      ),
    );
  }
  Widget _buildDateTile(
      BuildContext context, {
        required String label,
        required IconData icon,
        required DateTime? dateValue,
        required Function(DateTime date) onDateSelected,
      }) {
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      leading: Icon(icon),
      title: Text(
        dateValue == null
            ? label
            : '$label: ${dateValue.day}/${dateValue.month}/${dateValue.year}',
      ),
      trailing: const Icon(Icons.arrow_drop_down),
      onTap: () async {
        final DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );
        if (pickedDate != null && pickedDate != dateValue) {
          onDateSelected(pickedDate);
        }
      },
    );
  }
  Widget _buildTimeTile(
      BuildContext context, {
        required String label,
        required IconData icon,
        required TimeOfDay? timeValue,
        required Function(TimeOfDay time) onTimeSelected,
      }) {
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      leading: Icon(icon),
      title: Text(
        timeValue == null
            ? label
            : '$label: ${timeValue.format(context)}',
      ),
      trailing: const Icon(Icons.arrow_drop_down),
      onTap: () async {
        final TimeOfDay? pickedTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        );
        if (pickedTime != null && pickedTime != timeValue) {
          onTimeSelected(pickedTime);
        }
      },
    );
  }
}