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
}
