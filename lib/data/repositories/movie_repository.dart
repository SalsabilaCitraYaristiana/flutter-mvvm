import 'package:flutter_mvvm/data/services/omdb_service.dart';
import 'package:flutter_mvvm/models/movie_detail_model.dart';
import 'package:flutter_mvvm/models/movie_model.dart';

class MovieRepository {
  final OmdbService _omdbService;

  MovieRepository({required OmdbService omdbService}) : _omdbService = omdbService;

  Future<List<Movie>> fetchMovies(String query) async {
    try {
      final rawData = await _omdbService.getMovies(query);
      return rawData.map((json) => Movie.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<MovieDetailModel> fetchMovieDetail(String imdbId) async {
    try {
      final rawData = await _omdbService.getMovieDetail(imdbId);
      return MovieDetailModel.fromJson(rawData);
    } catch (e) {
      rethrow;
    }
  }
}
