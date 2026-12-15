import 'package:get/get.dart';

import '../../students/models/student.dart';
import '../controllers/student_details_controller.dart';

class StudentDetailsBinding extends Bindings {
  @override
  void dependencies() {
    final student = Get.arguments as Student;
    Get.lazyPut<StudentDetailsController>(
      () => StudentDetailsController(student: student),
    );
  }
}
