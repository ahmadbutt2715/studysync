import 'dart:math';
import 'dart:developer' as developer;

import 'package:frontend/models/university.dart';
import 'package:frontend/services.dart/remote_services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';

const _fieldBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(8)),
  borderSide: BorderSide(color: Color(0xFFDDE3EC)),
);
const _fieldLabelStyle = TextStyle(fontSize: 14, color: Color(0xFF0F172A));

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});
  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  List<University> universities = [];
  bool isLoadingUniversities = true;
  String? universityLoadError;

  Future<void> getAllUniversities() async {
    try {
      final result = await RemoteService().getUniversities();
      if (!mounted) return;

      setState(() {
        universities = result;
        isLoadingUniversities = false;
      });
    } catch (error) {
      debugPrint('Failed to load universities: $error');
      if (!mounted) return;

      setState(() {
        isLoadingUniversities = false;
        universityLoadError = 'Unable to load universities. Check that the backend is running and accessible.';
      });
    }
  }

  void retryLoadingUniversities() {
    setState(() {
      isLoadingUniversities = true;
      universityLoadError = null;
    });
    getAllUniversities();
  }

  String selectedType = 'Lecture Notes';
  PlatformFile? selectedFile;

  Future<void> pickFile() async {
    PlatformFile? file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (file != null) {
      setState(() {
        selectedFile = file;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    getAllUniversities();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Text('Upload Content'),
            const Text(
              'Upload your content here',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
      body: Container(
        margin: EdgeInsets.all(10),
        width: double.infinity,

        color: const Color.fromARGB(255, 245, 247, 247),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                width: double.infinity,
                color: const Color.fromARGB(255, 250, 250, 250),
                child: Text(
                  'Resource Type',
                  style: TextStyle(fontSize: 16, color: Color(0xFF0F172A)),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == 'Lecture Notes'
                            ? const Color(0xFF1D4ED8)
                            : Colors.white,
                        foregroundColor: selectedType == 'Lecture Notes'
                            ? Colors.white
                            : Colors.black,
                      ),
                      onPressed: () {
                        setState(() {
                          selectedType = 'Lecture Notes';
                        });
                        // Handle button press
                      },
                      child: const Text('Lecture Notes'),
                    ),
                    SizedBox(width: 10), // Add some spacing between buttons
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == 'Past Papers'
                            ? const Color(0xFF1D4ED8)
                            : Colors.white,
                        foregroundColor: selectedType == 'Past Papers'
                            ? Colors.white
                            : Colors.black,
                      ),
                      onPressed: () {
                        setState(() {
                          selectedType = 'Past Papers';
                        }); // Handle button press
                      },
                      child: const Text('Past Papers'),
                    ),
                    SizedBox(width: 10), // Add some spacing between buttons
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == "Slides"
                            ? const Color(0xFF1D4ED8)
                            : Colors.white,
                        foregroundColor: selectedType == 'Slides'
                            ? Colors.white
                            : Colors.black,
                      ),
                      onPressed: () {
                        setState(() {
                          selectedType = "Slides";
                        }); // Handle button press
                      },
                      child: const Text('Slides'),
                    ),
                    SizedBox(width: 10), // Add some spacing between buttons
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedType == 'Study'
                            ? const Color(0xFF1D4ED8)
                            : Colors.white,
                        foregroundColor: selectedType == 'Study'
                            ? Colors.white
                            : Colors.black,
                      ),
                      onPressed: () {
                        setState(() {
                          selectedType = 'Study';
                        });
                        // Handle button press
                      },
                      child: const Text('Study'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(24),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFDDE3EC)),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x140F172A),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Form(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Note Details',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 24),
                          const Text('Note Title', style: _fieldLabelStyle),
                          const SizedBox(height: 8),
                          TextFormField(
                            decoration: const InputDecoration(
                              hintText:
                                  "e.g. Trees, Graphs & Dijkstra's Algorithm",
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 22,
                              ),
                              border: _fieldBorder,
                            ),
                          ),
                          const SizedBox(height: 28),
                          const Text('University', style: _fieldLabelStyle),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            menuMaxHeight: 200,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              border: _fieldBorder,
                            ),
                            hint: const Text('Select your university'),
                            items: universities
                                .map(
                                  (university) => DropdownMenuItem<String>(
                                    value: university.name,
                                    child: Text(university.name),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {},
                          ),
                          if (isLoadingUniversities)
                            const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Text('Loading universities...'),
                            )
                          else if (universityLoadError != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    universityLoadError!,
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                  TextButton.icon(
                                    onPressed: retryLoadingUniversities,
                                    icon: const Icon(Icons.refresh),
                                    label: const Text('Retry'),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 24),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Department',
                                      style: _fieldLabelStyle,
                                    ),
                                    const SizedBox(height: 8),
                                    DropdownButtonFormField<String>(
                                      menuMaxHeight: 200,
                                      isExpanded: true,
                                      decoration: const InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 10,
                                        ),
                                        border: _fieldBorder,
                                      ),
                                      hint: const Text('Select department'),
                                      items: [
                                        DropdownMenuItem(
                                          value: 'Computer Science',
                                          child: Text('Computer Science'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Business',
                                          child: Text('Business'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Humanities',
                                          child: Text('Humanities'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Social Sciences',
                                          child: Text('Social Sciences'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'IT',
                                          child: Text('IT'),
                                        ),
                                      ],
                                      onChanged: (value) {},
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Semester',
                                      style: _fieldLabelStyle,
                                    ),
                                    const SizedBox(height: 8),
                                    DropdownButtonFormField<String>(
                                      menuMaxHeight: 200,
                                      isExpanded: true,
                                      decoration: const InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 10,
                                        ),
                                        border: _fieldBorder,
                                      ),
                                      hint: const Text('Select semester'),
                                      items: [
                                        DropdownMenuItem(
                                          value: 'Semester 1',
                                          child: Text('Semester 1'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Semester 2',
                                          child: Text('Semester 2'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Semester 3',
                                          child: Text('Semester 3'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Semester 4',
                                          child: Text('Semester 4'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Semester 5',
                                          child: Text('Semester 5'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Semester 6',
                                          child: Text('Semester 6'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'Semester 7',
                                          child: Text('Semester 7'),
                                        ),
                                      ],
                                      onChanged: (value) {},
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          const Text('Course', style: _fieldLabelStyle),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            menuMaxHeight: 200,
                            isExpanded: true,
                            hint: const Text('Select course'),
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              border: _fieldBorder,
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'Programming',
                                child: Text('Programming'),
                              ),
                              DropdownMenuItem(
                                value: 'Databases',
                                child: Text('Databases'),
                              ),
                              DropdownMenuItem(
                                value: 'Networks',
                                child: Text('Networks'),
                              ),
                            ],
                            onChanged: (value) {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFDDE3EC)),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x140F172A),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Attachment', style: _fieldLabelStyle),
                        const Text(
                          'PDF  ·  Max 10 MB',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 178,
                      child: CustomPaint(
                        painter: _DashedBorderPainter(),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(6),
                            onTap: selectedFile == null ? pickFile : null,
                            child: SizedBox(
                              width: double.infinity,
                              child: selectedFile == null
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFEEF3FF),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.upload_file,
                                            color: Color(0xFF315EFF),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        const Text(
                                          'Choose a PDF file',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        const Text(
                                          'Select a file from your device',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFF475569),
                                          ),
                                        ),
                                      ],
                                    )
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.insert_drive_file_outlined,
                                          color: Color(0xFF315EFF),
                                        ),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            selectedFile!.name,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            setState(() {
                                              selectedFile = null;
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.close,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF304FDF),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      developer.log('Upload Notes button pressed');
                    },
                    icon: const Icon(Icons.upload, size: 18),
                    label: const Text('Upload Notes'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD8E1EF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0.5, 0.5, size.width - 1, size.height - 1),
          const Radius.circular(6),
        ),
      );

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = distance + 5 < metric.length ? distance + 5 : metric.length;
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += 9;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
