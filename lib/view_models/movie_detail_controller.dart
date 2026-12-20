import 'package:flutter_mvvm/data/repositories/movie_repository.dart';
import 'package:flutter_mvvm/models/movie_detail_model.dart';
import 'package:get/get.dart';

class MovieDetailController extends GetxController {
  final MovieRepository _repository;

  MovieDetailController({required MovieRepository repository}) : _repository = repository;

  var isLoading = true.obs;
  var movieDetail = Rxn<MovieDetailModel>();
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final String imdbId = Get.arguments;
    getMovieDetail(imdbId);
  }

  Future<void> getMovieDetail(String imdbId) async {
    try {
      isLoading(true);
      errorMessage('');
      final result = await _repository.fetchMovieDetail(imdbId);
      movieDetail.value = result;
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
