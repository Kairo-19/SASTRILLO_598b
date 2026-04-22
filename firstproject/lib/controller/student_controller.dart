import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firstproject/model/student_model.dart';

class StudentController {
  final supabase = Supabase.instance.client;

  Future<List<Student>> getStudents() async {
    final data = await supabase.from('students').select() as List<dynamic>;
    return data.map((item) => Student.fromMap(item as Map<String, dynamic>)).toList();
  }

  Future<void> addStudent(Student student) async {
    await supabase.from('students').insert(student.toMap());
  }

  Future<void> deleteStudent(int id) async {
    await supabase.from('students').delete().eq('id', id);
  }

  List<Student> searchStudents(List<Student> students, String query) {
    if (query.isEmpty) return students;
    return students.where((student) => student.name.toLowerCase().contains(query.toLowerCase())).toList();
  }

  double getClassAverage(List<Student> students) {
    if (students.isEmpty) return 0.0;
    return students.map((student) => student.average).reduce((a, b) => a + b) / students.length;
  }

  int countPassed(List<Student> students) {
    return students.where((student) => student.status == 'Passed').length;
  }

  int countFailed(List<Student> students) {
    return students.where((student) => student.status == 'Failed').length;
  }
}