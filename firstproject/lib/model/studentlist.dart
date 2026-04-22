import 'package:flutter/material.dart';
import 'package:firstproject/model/studentdata.dart';
import 'package:firstproject/model/studentmodel.dart';

class Studentlist extends StatefulWidget {
const Studentlist({super.key});

@override
State<Studentlist> createState() => _StudentlistState();
}

class _StudentlistState extends State<Studentlist> {
  final StudentService studentService = StudentService();
  List<Student> _students = [];
  bool _isLoading = true;
  String? _errorMessage;

  Future<void> _loadStudents() async {
    try {
      final students = await studentService.fetchStudents();
      setState(() {
        _students = students;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load students: $e';
        _isLoading = false;
      });
    }
  }

@override
  void initState() {
    _loadStudents();
    super.initState();
  }

@override
Widget build(BuildContext context) {
  if (_isLoading) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  } else if (_errorMessage != null) {
    return Scaffold(
      body: Center(child: Text(_errorMessage!)),
    );
  } else {
    return Scaffold(
      body: ListView.builder(
        itemCount: _students.length,
        itemBuilder: (context, index) {
          final students = _students[index];
          return ListTile(
            title: Text("${students.name}"),
            subtitle: Text("Age: ${students.age}, GPA: ${students.gpa}"),
          );
        },
      ),
    );
  }
}
}