import 'package:frontend/models/department.dart';
import 'package:frontend/models/course.dart';
import 'package:frontend/models/university.dart';
import 'package:http/http.dart' as http;

class RemoteService {
  Future<List<University>> getUniversities() async {
    final url = Uri.parse('http://127.0.0.1:8000/api/v1/universities/');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load universities (HTTP ${response.statusCode}).',
      );
    }

    return universityFromJson(response.body);
  }

  Future<List<Department>> getDepartments(int universityId) async {
    final url = Uri.parse(
      'http://127.0.0.1:8000/api/v1/departments/$universityId',
    );
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load departments (HTTP ${response.statusCode}).',
      );
    }

    return departmentFromJson(response.body);
  }

  Future<List<Course>> getCourses(
    int universityId,
    int departmentId,
    int semester,
  ) async {
    final url = Uri.parse(
      'http://127.0.0.1:8000/api/v1/courses/'
      '?university_id=$universityId'
      '&department_id=$departmentId'
      '&semester=$semester',
    );
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load courses (HTTP ${response.statusCode}).');
    }

    return courseFromJson(response.body);
  }
}
