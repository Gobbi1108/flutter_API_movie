import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import 'package:desafio_cubos/models/movie_details_model.dart';
import 'package:desafio_cubos/models/movie_model.dart';

class MovieRepository {
  final String _apiKey = dotenv.env['TMDB_API_KEY'] ?? '';
  final String _baseUrl = "https://api.themoviedb.org/3";

  final Map<int, String> _genreMap = {
    28: "Ação",
    12: "Aventura",
    16: "Animação",
    35: "Comédia",
    80: "Crime",
    99: "Documentário",
    18: "Drama",
    10751: "Família",
    14: "Fantasia",
    36: "História",
    27: "Terror",
    10402: "Música",
    9648: "Mistério",
    10749: "Romance",
    878: "Ficção Científica",
    10770: "Cinema TV",
    53: "Thriller",
    10752: "Guerra",
    37: "Faroeste",
  };

  Future<List<Movie>> getPopularMovies() async {
    final url = Uri.parse(
      '$_baseUrl/movie/popular?api_key=$_apiKey&language=pt-BR&page=1',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> results = data['results'];

      return results.map((json) => _mapJsonToMovie(json)).toList();
    } else {
      throw Exception('Erro ao carregar filmes');
    }
  }

  Future<MovieDetail> getMovieDetail(int movieId) async {
    final url = Uri.parse(
      '$_baseUrl/movie/$movieId?api_key=$_apiKey&language=pt-BR&append_to_response=credits',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return _mapJsonToDetail(json.decode(response.body));
    } else {
      throw Exception('Erro ao carregar detalhes');
    }
  }

  Movie _mapJsonToMovie(Map<String, dynamic> json) {
    final String posterPath = json['poster_path'] ?? "";
    final String fullImageUrl = posterPath.isNotEmpty
        ? "https://image.tmdb.org/t/p/w500$posterPath"
        : "https://dummyimage.com/500x750/000/fff.jpg&text=Sem+Imagem";

    final List<dynamic> genreIds = json['genre_ids'] ?? [];
    final List<String> genreNames = genreIds
        .map((id) => _genreMap[id] ?? "Outros")
        .toList();

    return Movie(
      id: json['id'],
      title: json['title'],
      imageUrl: fullImageUrl,
      genres: genreNames,
    );
  }

  MovieDetail _mapJsonToDetail(Map<String, dynamic> json) {
    final int runtimeMin = json['runtime'] ?? 0;
    final String formattedRuntime =
        "${runtimeMin ~/ 60}h ${runtimeMin % 60}min";

    final List<dynamic> genresList = json['genres'] ?? [];
    final List<String> genresStrings = genresList
        .map((g) => g['name'].toString())
        .toList();

    String directorName = "Desconhecido";
    List<String> castNames = [];

    if (json['credits'] != null) {
      final crew = json['credits']['crew'] as List<dynamic>;
      final directorData = crew.firstWhere(
        (m) => m['job'] == 'Director',
        orElse: () => null,
      );
      if (directorData != null) directorName = directorData['name'];

      final cast = json['credits']['cast'] as List<dynamic>;
      castNames = cast.take(4).map((m) => m['name'].toString()).toList();
    }

    String production = "N/A";
    if (json['production_companies'] != null &&
        (json['production_companies'] as List).isNotEmpty) {
      production = json['production_companies'][0]['name'];
    }

    return MovieDetail(
      title: json['title'],
      originalTitle: json['original_title'],
      posterUrl: json['poster_path'] != null
          ? "https://image.tmdb.org/t/p/w500${json['poster_path']}"
          : "",
      voteAverage: (json['vote_average'] as num).toDouble(),
      releaseYear: (json['release_date'] as String).split('-')[0],
      runtime: formattedRuntime,
      genres: genresStrings,
      overview: json['overview'] ?? "Sem descrição.",
      budget:
          "\$ ${(json['budget'] ?? 0).toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}",
      productionCompany: production,
      director: directorName,
      cast: castNames.join(", "),
    );
  }
}
