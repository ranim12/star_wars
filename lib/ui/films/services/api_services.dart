import 'package:dio/dio.dart';
import 'package:star_wars/ui/films/models/films_output.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<FilmsOutput?> fetchFilms() async {
    try {
      final response = await _dio.get('https://swapi.dev/api/films');

      if (response.statusCode == 200) {
        // Convert the response data (JSON) to your model
        // response.data can be Map<String, dynamic> directly in Dio
        final filmsOutput = FilmsOutput.fromJson(response.data);
        return filmsOutput;
      } else {
        print('Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception: $e');
      return null;
    }
  }
}
