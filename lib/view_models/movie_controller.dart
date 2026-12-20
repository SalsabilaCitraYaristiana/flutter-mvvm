import 'package:flutter_mvvm/data/repositories/movie_repository.dart';
import 'package:flutter_mvvm/models/movie_model.dart';
import 'package:get/get.dart';

class MovieController extends GetxController {
  final MovieRepository _repository;

  MovieController({required MovieRepository repository}) : _repository = repository;

  var isLoading = false.obs;
  var movieList = <Movie>[].obs;
  var errorMessage = ''.obs;

  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) return;

    try {
      isLoading(true);
      errorMessage('');
      final results = await _repository.fetchMovies(query);
      movieList.assignAll(results);
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
