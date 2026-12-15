import 'package:get/get.dart';

import '../models/student.dart';

class StudentsController extends GetxController {
  static const studentCountId = 'student-count';

  final students = <Student>[
    Student(name: 'Oday Alqarra', universityId: '12025123', average: 90),
    Student(name: 'Ahmad Alqarra', universityId: '12023123', average: 92.5),
    Student(name: 'Omar Alqarra', universityId: '12024123', average: 88),
    Student(name: 'Sara Ahmad', universityId: '12022123', average: 95),
    Student(name: 'Sami Alqarra', universityId: '12024123', average: 87.5),
    Student(name: 'Mona Ahmad', universityId: '12026123', average: 91),
    Student(name: 'Adel Mohammed', universityId: '12020123', average: 84),
    Student(name: 'Momen Saad', universityId: '12021236', average: 99),
  ].obs;

  bool containsUniversityId(String universityId) {
    final normalizedId = universityId.trim().toLowerCase();
    return students.any(
      (student) => student.universityId.toLowerCase() == normalizedId,
    );
  }

  bool addStudent({
    required String name,
    required String universityId,
    required double average,
  }) {
    final cleanName = name.trim();
    final cleanId = universityId.trim();

    if (cleanName.isEmpty || cleanId.isEmpty || containsUniversityId(cleanId)) {
      return false;
    }

    students.insert(
      0,
      Student(name: cleanName, universityId: cleanId, average: average),
    );
    update([studentCountId]);
    return true;
  }

  void removeStudent(Student student) {
    students.removeWhere((item) => item.universityId == student.universityId);
    update([studentCountId]);
  }
}
