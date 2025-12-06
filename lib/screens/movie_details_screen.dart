import 'package:desafio_cubos/widgets/details_card_widget.dart';
import 'package:desafio_cubos/widgets/details_simple_widget.dart';
import 'package:desafio_cubos/widgets/gen_card_widget.dart';
import 'package:flutter/material.dart';

import 'package:desafio_cubos/models/movie_details_model.dart';
import 'package:desafio_cubos/repositories/movie_repository.dart';

class MovieDetailScreen extends StatefulWidget {
  final int movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final MovieRepository _repository = MovieRepository();
  MovieDetail? _detail;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    try {
      final detail = await _repository.getMovieDetail(widget.movieId);
      setState(() {
        _detail = detail;
        _isLoading = false;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || _detail == null) {
      return const Scaffold(
        backgroundColor: Color(0xFFF3F3F3),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF0F3460)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  padding: EdgeInsets.only(left: 10),
                  alignment: Alignment.centerLeft,
                ),
                child: SizedBox(
                  width: 80,
                  child: Row(
                    children: [
                      Icon(
                        Icons.arrow_back_ios,
                        size: 18,
                        color: Colors.grey[700],
                      ),
                      Text(
                        "Voltar",
                        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Center(
                child: Hero(
                  tag: 'poster_${widget.movieId}',
                  child: Container(
                    height: 400,
                    width: 280,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 15,
                          offset: const Offset(0, 10),
                        ),
                      ],
                      image: DecorationImage(
                        image: NetworkImage(_detail!.posterUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              Center(
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black),
                    children: [
                      TextSpan(
                        text: _detail!.voteAverage.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(
                        text: " / 10",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Center(
                child: Text(
                  _detail!.title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Center(
                child: Text(
                  "Título original: ${_detail!.originalTitle}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DetailsCardWidget(
                    detail1: 'Ano: ',
                    detail2: _detail!.releaseYear,
                  ),
                  const SizedBox(width: 15),
                  DetailsCardWidget(
                    detail1: 'Duração: ',
                    detail2: _detail!.runtime,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: _detail!.genres
                      .take(3)
                      .map((g) => GenCardWidget(gen: g.toUpperCase()))
                      .toList(),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Descrição",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 10),
              Text(
                _detail!.overview,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 30),

              DetailsCardWidget(
                detail1: 'ORÇAMENTO: ',
                detail2: _detail!.budget,
              ),
              DetailsCardWidget(
                detail1: 'PRODUTORAS: ',
                detail2: _detail!.productionCompany,
              ),
              DetailsSimpleWidget(
                detail1: 'DIRETOR: ',
                detail2: _detail!.director,
              ),
              DetailsSimpleWidget(detail1: 'ELENCO: ', detail2: _detail!.cast),
              const SizedBox(height: 47.33),
            ],
          ),
        ),
      ),
    );
  }
}
