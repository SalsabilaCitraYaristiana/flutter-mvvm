import 'package:flutter/material.dart';
import 'package:flutter_mvvm/view_models/movie_detail_controller.dart';
import 'package:get/get.dart';

class MovieDetailView extends GetView<MovieDetailController> {
  const MovieDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Film")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }
        final movie = controller.movieDetail.value;
        if (movie == null) {
          return const Center(child: Text("Data detail tidak ditemukan"));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    movie.poster,
                    height: 300,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.broken_image, size: 100),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                movie.title,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text("Tahun: ${movie.year} • Rating IMDb: ⭐ ${movie.imdbRating}"),
              const SizedBox(height: 4),
              Text("Genre: ${movie.genre}"),
              const SizedBox(height: 4),
              Text("Durasi: ${movie.runtime}"),
              const SizedBox(height: 4),
              Text("Sutradara: ${movie.director}"),
              const SizedBox(height: 4),
              Text("Pemeran: ${movie.actors}"),
              const Divider(height: 24),
              const Text(
                "Sinopsis",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(movie.plot, textAlign: TextAlign.justify),
            ],
          ),
        );
      }),
    );
  }
}
