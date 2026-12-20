import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class OmdbService {
  final String apiKey = dotenv.env['API_KEY']!;
  final String baseUrl = dotenv.env['BASE_URL']!;

  Future<List<dynamic>> getMovies(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl?apikey=$apiKey&s=$query'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      if (data['Response'] == "True") {
        return data['Search'];
      } else {
        return [];
      }
    } else {
      throw Exception('Gagal koneksi ke server');
    }
  }

  Future<dynamic> getMovieDetail(String imdbId) async {
    final response = await http.get(
      Uri.parse('$baseUrl?apikey=$apiKey&i=$imdbId&plot=full'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      if (data['Response'] == "True") {
        return data;
      } else {
        throw Exception(data['Error'] ?? 'Detail film tidak ditemukan');
      }
    } else {
      throw Exception('Gagal koneksi ke server');
    }
  }
}
