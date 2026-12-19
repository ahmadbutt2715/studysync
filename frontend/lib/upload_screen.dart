import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});
  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  String selectedType = 'Lecture Notes';
  PlatformFile? selectedFile;

  Future<void> pickFile() async {
    PlatformFile? file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'pptx', 'doc', 'docx'],
    );

    if (file != null) {
      setState(() {
        selectedFile = file;
      });
    }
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
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              width: double.infinity,
              color: const Color.fromARGB(255, 250, 250, 250),
              child: Text(
                'Resource Type',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
            Container(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              width: double.infinity,
              color: Colors.white,
              child: Column(
                children: [
                  Form(
                    child: Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Note Title',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextFormField(
                            decoration: const InputDecoration(
                              labelText: 'Title',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ), // Add some spacing between the dropdowns
                          Text(
                            'University',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          DropdownButtonFormField<String>(
                            menuMaxHeight: 200,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'Select your University',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                              ),
                            ),
                            items: [
                              DropdownMenuItem(
                                value: 'Arid university',
                                child: Text('Arid university'),
                              ),
                              DropdownMenuItem(
                                value: 'Islamic university',
                                child: Text('Islamic university'),
                              ),
                              DropdownMenuItem(
                                value: 'Numl',
                                child: Text('NUML'),
                              ),
                              DropdownMenuItem(
                                value: 'IQRA university',
                                child: Text('IQRA university'),
                              ),
                            ],
                            onChanged: (value) {},
                          ),
                          SizedBox(
                            height: 15,
                          ), // Add some spacing between the dropdowns
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Department',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    DropdownButtonFormField<String>(
                                      menuMaxHeight: 200,
                                      isExpanded: true,
                                      decoration: const InputDecoration(
                                        labelText: 'Department',
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(15),
                                          ),
                                        ),
                                      ),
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
                              SizedBox(
                                width: 10,
                              ), // Add some spacing between the dropdowns
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Semester',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    DropdownButtonFormField<String>(
                                      menuMaxHeight: 200,
                                      isExpanded: true,
                                      decoration: const InputDecoration(
                                        labelText: 'Semester',
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(15),
                                          ),
                                        ),
                                      ),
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
                          SizedBox(
                            height: 15,
                          ), // Add some spacing between the dropdowns
                          Text(
                            'Course',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextFormField(
                            decoration: const InputDecoration(
                              labelText: 'Enter your Course',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(color: Colors.white),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Attachment',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'PDF,PPTX,DOCS',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black.withValues(alpha: 0.6),
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Row(
                      children: [
                        Icon(
                          Icons.cloud_upload_outlined,
                          size: 25,
                          color: Colors.blue,
                        ),

                        SizedBox(width: 10),

                        if (selectedFile == null)
                          ElevatedButton(
                            onPressed: pickFile,
                            child: Text('Choose File'),
                          )
                        else ...[
                          Expanded(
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
                            icon: Icon(Icons.close, color: Colors.red),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Container(
              width: double.infinity,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 10, 114, 234),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  print('uploaded successfully');
                },
                child: Text(
                  'Upload',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 245, 243, 243),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
