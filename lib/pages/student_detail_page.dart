
import 'package:classwork3/models/student.dart';
import 'package:material_ui/material_ui.dart';

import 'output_page.dart';

class StudentDetailPage extends StatefulWidget {
  const StudentDetailPage({super.key});

  @override
  State<StudentDetailPage> createState() =>
      _StudentDetailPageState();
}

class _StudentDetailPageState extends State<StudentDetailPage> {

  final _formKey = GlobalKey<FormState>();

  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();

  String? _selectedCity;

  // Store student details
  List<Student> lstStudents = [];

  // Dropdown city items
  final List<DropdownMenuItem<String>> _cities = [
    const DropdownMenuItem(
      value: "Chitwan",
      child: Text("Chitwan"),
    ),
    const DropdownMenuItem(
      value: "Kathmandu",
      child: Text("Kathmandu"),
    ),
    const DropdownMenuItem(
      value: "Pokhara",
      child: Text("Pokhara"),
    ),
  ];

  // Add student to the list
  void addStudent() {
    if (_formKey.currentState!.validate()) {

      Student student = Student(
        fname: _fnameController.text.trim(),
        lname: _lnameController.text.trim(),
        city: _selectedCity!,
      );

      setState(() {
        lstStudents.add(student);
      });

      // Clear fields after adding
      _fnameController.clear();
      _lnameController.clear();

      setState(() {
        _selectedCity = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Student added successfully!'),
        ),
      );
    }
  }

  // Delete student from the input page list
  void deleteStudent(int index) {
    setState(() {
      lstStudents.removeAt(index);
    });
  }

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [

              const SizedBox(height: 20),

              // First Name
              TextFormField(
                controller: _fnameController,
                decoration: InputDecoration(
                  labelText: 'First Name',
                  hintText: 'Enter first name',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter first name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Last Name
              TextFormField(
                controller: _lnameController,
                decoration: InputDecoration(
                  labelText: 'Last Name',
                  hintText: 'Enter last name',
                  prefixIcon:
                      const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter last name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // City Dropdown
              DropdownButtonFormField<String>(
                value: _selectedCity,
                items: _cities,

                onChanged: (value) {
                  setState(() {
                    _selectedCity = value;
                  });
                },

                decoration: InputDecoration(
                  labelText: 'City',
                  prefixIcon:
                      const Icon(Icons.location_city),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a city';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Buttons
              Row(
                children: [

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: addStudent,
                      icon: const Icon(Icons.add),
                      label: const Text('Add Student'),

                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OutputPage(
                              lstStudents: lstStudents,
                            ),
                          ),
                        );
                      },

                      icon: const Icon(Icons.visibility),
                      label: const Text('View Students'),

                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Display student list or No Data
              lstStudents.isEmpty
                  ? Text(
                      "No Data",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.grey.shade400,
                      ),
                    )

                  : SizedBox(
                      height: 300,

                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: lstStudents.length,

                        separatorBuilder: (context, index) =>
                            const Divider(),

                        itemBuilder: (context, index) {

                          return ListTile(
                            leading: const Icon(
                              Icons.person_outline,
                            ),

                            title: Text(
                              '${lstStudents[index].fname} '
                              '${lstStudents[index].lname}',
                            ),

                            subtitle: Text(
                              lstStudents[index].city,
                            ),

                            trailing: IconButton(
                              onPressed: () =>
                                  deleteStudent(index),

                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
