import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:desafio_cubos/controllers/movie_controller.dart';
import 'package:desafio_cubos/screens/movie_details_screen.dart';
import 'package:desafio_cubos/widgets/movie_card_widget.dart';

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MovieController());

    const Color darkBlue = Color(0xFF0F3460);
    const Color greyBackground = Color(0xFFF3F3F3);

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
                  color: greyBackground,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  onChanged: controller.updateSearch,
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
                  itemCount: controller.categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final category = controller.categories[index];
                    return Obx(() {
                      final isSelected =
                          controller.selectedCategory.value == category;
                      return GestureDetector(
                        onTap: () => controller.toggleCategory(category),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? darkBlue : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? darkBlue
                                  : Colors.grey.shade300,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              category,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.black54,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),
              const SizedBox(height: 25),

              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (controller.filteredMovies.isEmpty) {
                    return const Center(
                      child: Text("Nenhum filme encontrado."),
                    );
                  }

                  return ListView.builder(
                    itemCount: controller.filteredMovies.length,
                    itemBuilder: (context, index) {
                      final movie = controller.filteredMovies[index];
                      return GestureDetector(
                        onTap: () =>
                            Get.to(() => MovieDetailScreen(movieId: movie.id)),
                        child: MovieCard(movie: movie),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
