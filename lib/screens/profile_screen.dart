import 'package:flutter/material.dart';
import '../models/favorite_manager.dart';
import '../models/movie.dart';
import '../screens/detail_screen.dart';
import '../utils/route_animation.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Movie> favorites = FavoriteManager.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // 🌸 Avatar
            Center(
              child: CircleAvatar(
                radius: 65,
                backgroundColor: Colors.pinkAccent,
                child: const CircleAvatar(
                  radius: 60,
                  backgroundImage:
                      AssetImage("assets/images/avatar.jpg"),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Hoài Thương 🌸",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              "Phim yêu thích: ${favorites.length}",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // 🎬 Danh sách favorite (scroll ngang)
            Expanded(
              child: favorites.isEmpty
                  ? const Center(
                      child: Text("Chưa có phim yêu thích"),
                    )
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: favorites.length,
                      itemBuilder: (context, index) {
                        final movie = favorites[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              createRoute(
                                DetailScreen(movie: movie),
                              ),
                            );
                          },
                          child: Container(
                            width: 150,
                            margin: const EdgeInsets.only(right: 10),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: Image.network(
                                    movie.image,
                                    height: 200,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  movie.title,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}