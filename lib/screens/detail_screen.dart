import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/favorite_manager.dart';

class DetailScreen extends StatefulWidget {
  final Movie movie;

  const DetailScreen({super.key, required this.movie});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool isFav;

  @override
  void initState() {
    super.initState();
    isFav = FavoriteManager.isFavorite(widget.movie);
  }

  void toggleFavorite() {
    setState(() {
      if (isFav) {
        FavoriteManager.remove(widget.movie);
      } else {
        FavoriteManager.add(widget.movie);
      }
      isFav = !isFav;
    });
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: Column(
        children: [
          Image.network(
            movie.image,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  movie.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.pinkAccent,
                  ),
                ),
                const SizedBox(height: 10),
                Text(movie.description),
                const SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: toggleFavorite,
                  child: Text(
                    isFav
                        ? "💔 Xoá khỏi yêu thích"
                        : "💖 Thêm vào yêu thích",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}