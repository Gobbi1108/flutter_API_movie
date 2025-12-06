class MovieDetail {
  final String title;
  final String originalTitle;
  final String posterUrl;
  final double voteAverage;
  final String releaseYear;
  final String runtime;
  final List<String> genres;
  final String overview;
  final String budget;
  final String productionCompany;
  final String director;
  final String cast;

  MovieDetail({
    required this.title,
    required this.originalTitle,
    required this.posterUrl,
    required this.voteAverage,
    required this.releaseYear,
    required this.runtime,
    required this.genres,
    required this.overview,
    required this.budget,
    required this.productionCompany,
    required this.director,
    required this.cast,
  });
}