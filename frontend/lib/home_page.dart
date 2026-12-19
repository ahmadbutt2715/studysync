import 'package:material_ui/material_ui.dart';

import 'upload_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _titleController = TextEditingController();

  String? _university;
  String? _department;
  String? _semester;
  String? _course;
  String? _fileName;

  // dummy data - replace with API data later
  final _universities = ['University A', 'University B'];
  final _departments = ['Computer Science', 'Software Engineering'];
  final _semesters = ['1', '2', '3', '4', '5', '6', '7', '8'];
  final _courses = ['Programming', 'Databases', 'Networks'];

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _pickFile() {
    // Todo: add real file picking
    setState(() => _fileName = 'dummy_notes.pdf');
  }

  void _upload() {
    // Todo: validate and send to backend
    debugPrint(
      '${_titleController.text}, $_university, $_department, '
      '$_semester, $_course, $_fileName',
    );
  }

  Widget _dropdown({
    required String label,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: items
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('StudySync')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            _dropdown(
              label: 'University',
              items: _universities,
              value: _university,
              onChanged: (v) => setState(() => _university = v),
            ),
            _dropdown(
              label: 'Department',
              items: _departments,
              value: _department,
              onChanged: (v) => setState(() => _department = v),
            ),
            _dropdown(
              label: 'Semester',
              items: _semesters,
              value: _semester,
              onChanged: (v) => setState(() => _semester = v),
            ),
            _dropdown(
              label: 'Course',
              items: _courses,
              value: _course,
              onChanged: (v) => setState(() => _course = v),
            ),
            OutlinedButton.icon(
              onPressed: _pickFile,
              icon: const Icon(Icons.attach_file),
              label: Text(_fileName ?? 'Choose file'),
            ),
            FilledButton(onPressed: _upload, child: const Text('Upload')),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UploadScreen()),
                );
              },
              child: const Text("Go to Upload"),
            ),
          ],
        ),
      ),
    );
  }
}
