import 'package:flutter/material.dart';

import 'package:desafio_cubos/models/movie_model.dart';
import 'package:desafio_cubos/repositories/movie_repository.dart';
import 'package:desafio_cubos/screens/movie_details_screen.dart';
import 'package:desafio_cubos/widgets/movie_card_widget.dart';

class MovieScreen extends StatefulWidget {
  const MovieScreen({super.key});

  @override
  State<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends State<MovieScreen> {
  final MovieRepository _repository = MovieRepository();

  final Color _darkBlue = const Color(0xFF0F3460);
  final Color _greyBackground = const Color(0xFFF3F3F3);

  List<Movie> _allMovies = [];
  List<Movie> _filteredMovies = [];
  bool _isLoading = true;

  String _searchText = "";
  String? _selectedCategory;
  final List<String> _categories = ["Ação", "Aventura", "Fantasia", "Comédia"];

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  Future<void> _loadMovies() async {
    try {
      final movies = await _repository.getPopularMovies();
      setState(() {
        _allMovies = movies;
        _filteredMovies = movies;
        _isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() => _isLoading = false);
    }
  }

  void _runFilter() {
    setState(() {
      _filteredMovies = _allMovies.where((movie) {
        final matchesSearch = movie.title.toLowerCase().contains(
          _searchText.toLowerCase(),
        );
        final matchesCategory =
            _selectedCategory == null ||
            movie.genres.contains(_selectedCategory);
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Filmes",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 20),

              Container(
                decoration: BoxDecoration(
                  color: _greyBackground,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  onChanged: (value) {
                    _searchText = value;
                    _runFilter();
                  },
                  decoration: const InputDecoration(
                    hintText: "Pesquise filmes",
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = _selectedCategory == category;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = isSelected ? null : category;
                          _runFilter();
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? _darkBlue : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? _darkBlue
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black54,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 25),

              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _filteredMovies.isEmpty
                    ? const Center(child: Text("Nenhum filme encontrado."))
                    : ListView.builder(
                        itemCount: _filteredMovies.length,
                        itemBuilder: (context, index) {
                          final movie = _filteredMovies[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MovieDetailScreen(movieId: movie.id),
                                ),
                              );
                            },
                            child: MovieCard(movie: movie),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
