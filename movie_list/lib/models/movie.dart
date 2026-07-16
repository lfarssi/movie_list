class Movie {
  final String genre;
  final String imdbRating;
  final String title;
  final String poster;
  final String year;
  final String rated;
  final String released;
  final String runtime;
  final String director;
  final String writer;
  final String actors;
  final String plot;
  final String language;
  final String country;
  final String awards;

  Movie(this.genre, this.imdbRating, this.title, this.poster,
      {this.year = '',
      this.rated = '',
      this.released = '',
      this.runtime = '',
      this.director = '',
      this.writer = '',
      this.actors = '',
      this.plot = '',
      this.language = '',
      this.country = '',
      this.awards = ''});

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      json['Genre'] ?? '',
      json['imdbRating'] ?? '0.0',
      json['Title'] ?? '',
      json['Poster'] ?? '',
      year: json['Year'] ?? '',
      rated: json['Rated'] ?? '',
      released: json['Released'] ?? '',
      runtime: json['Runtime'] ?? '',
      director: json['Director'] ?? '',
      writer: json['Writer'] ?? '',
      actors: json['Actors'] ?? '',
      plot: json['Plot'] ?? '',
      language: json['Language'] ?? '',
      country: json['Country'] ?? '',
      awards: json['Awards'] ?? '',
    );
  }
}
