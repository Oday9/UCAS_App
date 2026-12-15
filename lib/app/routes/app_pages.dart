import 'package:get/get.dart';

import '../../modules/student_details/bindings/student_details_binding.dart';
import '../../modules/student_details/views/student_details_view.dart';
import '../../modules/students/bindings/students_binding.dart';
import '../../modules/students/views/students_view.dart';
import 'app_routes.dart';

abstract final class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoutes.students,
      page: () => const StudentsView(),
      binding: StudentsBinding(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.studentDetails,
      page: () => const StudentDetailsView(),
      binding: StudentDetailsBinding(),
    ),
  ];
}
