import 'package:get/get.dart';
import 'package:desafio_cubos/models/movie_details_model.dart';
import 'package:desafio_cubos/repositories/movie_repository.dart';

class MovieDetailController extends GetxController {
  final int movieId;
  final MovieRepository _repository = MovieRepository();

  MovieDetailController({required this.movieId});

  final movieDetail = Rxn<MovieDetail>();
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadDetail();
  }

  Future<void> loadDetail() async {
    try {
      isLoading.value = true;
      final detail = await _repository.getMovieDetail(movieId);
      movieDetail.value = detail;
    } catch (e) {
      print("Erro ao carregar detalhes: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
