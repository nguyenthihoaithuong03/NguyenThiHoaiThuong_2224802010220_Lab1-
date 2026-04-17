import 'movie.dart';

class FavoriteManager {
  static List<Movie> favorites = [];

  static void add(Movie movie) {
    if (!favorites.contains(movie)) {
      favorites.add(movie);
    }
  }

  static void remove(Movie movie) {
    favorites.remove(movie);
  }

  static bool isFavorite(Movie movie) {
    return favorites.contains(movie);
  }
}