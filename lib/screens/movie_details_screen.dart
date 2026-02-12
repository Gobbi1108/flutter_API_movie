import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:desafio_cubos/controllers/movie_detail_controller.dart';
import 'package:desafio_cubos/widgets/details_card_widget.dart';
import 'package:desafio_cubos/widgets/details_simple_widget.dart';
import 'package:desafio_cubos/widgets/gen_card_widget.dart';

class MovieDetailScreen extends StatelessWidget {
  final int movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      MovieDetailController(movieId: movieId),
      tag: movieId.toString(),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF0F3460)),
          );
        }

        final detail = controller.movieDetail.value;

        if (detail == null) {
          return const Center(
            child: Text("Erro ao carregar detalhes do filme."),
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.only(left: 10),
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
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Center(
                  child: Hero(
                    tag: 'poster_$movieId',
                    child: Container(
                      height: 400,
                      width: 280,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 15,
                            offset: Offset(0, 10),
                          ),
                        ],
                        image: DecorationImage(
                          image: NetworkImage(detail.posterUrl),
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
                          text: detail.voteAverage.toStringAsFixed(1),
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
                    detail.title.toUpperCase(),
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
                    "Título original: ${detail.originalTitle}",
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DetailsCardWidget(
                      detail1: 'Ano: ',
                      detail2: detail.releaseYear,
                    ),
                    const SizedBox(width: 15),
                    DetailsCardWidget(
                      detail1: 'Duração: ',
                      detail2: detail.runtime,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    children: detail.genres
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
                  detail.overview,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 30),
                DetailsCardWidget(
                  detail1: 'ORÇAMENTO: ',
                  detail2: detail.budget,
                ),
                DetailsCardWidget(
                  detail1: 'PRODUTORAS: ',
                  detail2: detail.productionCompany,
                ),
                DetailsSimpleWidget(
                  detail1: 'DIRETOR: ',
                  detail2: detail.director,
                ),
                DetailsSimpleWidget(detail1: 'ELENCO: ', detail2: detail.cast),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      }),
    );
  }
}
