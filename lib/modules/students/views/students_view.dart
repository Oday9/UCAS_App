import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../controllers/students_controller.dart';
import '../models/student.dart';

class StudentsView extends GetView<StudentsController> {
  const StudentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GetBuilder<StudentsController>(
          id: StudentsController.studentCountId,
          builder: (studentsController) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Ucas App - Oday Alqarra'),
              Text(
                '${studentsController.students.length} students',
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              final students = controller.students;
              if (students.isEmpty) {
                return const Center(
                  child: Text(
                    'No students yet. Tap Add to create the first record.',
                    textAlign: TextAlign.center,
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                itemCount: students.length,
                itemBuilder: (context, index) => _StudentTile(
                  student: students[index],
                  onOpen: () => Get.toNamed<void>(
                    AppRoutes.studentDetails,
                    arguments: students[index],
                  ),
                  onDelete: () => controller.removeStudent(students[index]),
                ),
              );
            }),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: _showAddStudentDialog,
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF37846F),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddStudentDialog() {
    return Get.generalDialog<void>(
      pageBuilder: (context, animation, secondaryAnimation) =>
          _AddStudentDialog(controller: controller),
      barrierDismissible: false,
    );
  }
}

class _AddStudentDialog extends StatefulWidget {
  const _AddStudentDialog({required this.controller});

  final StudentsController controller;

  @override
  State<_AddStudentDialog> createState() => _AddStudentDialogState();
}

class _AddStudentDialogState extends State<_AddStudentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _averageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _averageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Student'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter the student name'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _idController,
                decoration: const InputDecoration(
                  labelText: 'University ID',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter the university ID';
                  }
                  if (widget.controller.containsUniversityId(value)) {
                    return 'This university ID is already in the list';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _averageController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Average (0-100)',
                  prefixIcon: Icon(Icons.grade_outlined),
                ),
                validator: (value) {
                  final average = double.tryParse(value?.trim() ?? '');
                  if (average == null) {
                    return 'Enter a valid average';
                  }
                  if (average < 0 || average > 100) {
                    return 'Average must be between 0 and 100';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: Get.back<void>, child: const Text('Cancel')),
        FilledButton(onPressed: _addStudent, child: const Text('Add')),
      ],
    );
  }

  void _addStudent() {
    if (!_formKey.currentState!.validate()) return;

    final added = widget.controller.addStudent(
      name: _nameController.text,
      universityId: _idController.text,
      average: double.parse(_averageController.text.trim()),
    );
    if (added) {
      Get.back<void>();
    }
  }
}

class _StudentTile extends StatelessWidget {
  const _StudentTile({
    required this.student,
    required this.onOpen,
    required this.onDelete,
  });

  final Student student;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onOpen,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            student.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          'Avg is : ${student.formattedAverage}%',
                          style: const TextStyle(
                            color: Color(0xFF37846F),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'ID : ${student.universityId}',
                      style: const TextStyle(
                        color: Color(0xFFD6A52F),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Delete ${student.name}',
            onPressed: onDelete,
            style: IconButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: const Color(0xFFD8D332),
            ),
            icon: const Icon(Icons.close, size: 18),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}
