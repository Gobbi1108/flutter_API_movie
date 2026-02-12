import 'package:get/get.dart';
import 'package:desafio_cubos/models/movie_model.dart';
import 'package:desafio_cubos/repositories/movie_repository.dart';

class MovieController extends GetxController {
  final MovieRepository _repository = MovieRepository();

  final _allMovies = <Movie>[].obs;
  final filteredMovies = <Movie>[].obs;
  final isLoading = true.obs;
  final searchText = "".obs;
  final selectedCategory = Rxn<String>();

  final List<String> categories = ["Ação", "Aventura", "Fantasia", "Comédia"];

  @override
  void onInit() {
    super.onInit();
    loadMovies();
  }

  Future<void> loadMovies() async {
    try {
      isLoading.value = true;
      final movies = await _repository.getPopularMovies();
      _allMovies.assignAll(movies);
      runFilter();
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void runFilter() {
    filteredMovies.assignAll(
      _allMovies.where((movie) {
        final matchesSearch = movie.title.toLowerCase().contains(
          searchText.value.toLowerCase(),
        );
        final matchesCategory =
            selectedCategory.value == null ||
            movie.genres.contains(selectedCategory.value);
        return matchesSearch && matchesCategory;
      }).toList(),
    );
  }

  void updateSearch(String value) {
    searchText.value = value;
    runFilter();
  }

  void toggleCategory(String category) {
    if (selectedCategory.value == category) {
      selectedCategory.value = null;
    } else {
      selectedCategory.value = category;
    }
    runFilter();
  }
}
