import 'dart:convert';

FilmsOutput filmsOutputFromJson(String str) => FilmsOutput.fromJson(json.decode(str));

String filmsOutputToJson(FilmsOutput data) => json.encode(data.toJson());

class FilmsOutput {
  int? count;
  dynamic next;
  dynamic previous;
  List<Result>? results;

  FilmsOutput({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  factory FilmsOutput.fromJson(Map<String, dynamic> json) => FilmsOutput(
    count: json["count"],
    next: json["next"],
    previous: json["previous"],
    results: json["results"] == null ? [] : List<Result>.from(json["results"]!.map((x) => Result.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "count": count,
    "next": next,
    "previous": previous,
    "results": results == null ? [] : List<dynamic>.from(results!.map((x) => x.toJson())),
  };
}

class Result {
  String? title;
  int? episodeId;
  String? openingCrawl;
  String? director;
  String? producer;
  String? releaseDate;
  List<String>? characters;
  List<String>? planets;
  List<String>? starships;
  List<String>? vehicles;
  List<String>? species;
  DateTime? created;
  DateTime? edited;
  String? url;

  Result({
    this.title,
    this.episodeId,
    this.openingCrawl,
    this.director,
    this.producer,
    this.releaseDate,
    this.characters,
    this.planets,
    this.starships,
    this.vehicles,
    this.species,
    this.created,
    this.edited,
    this.url,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    title: json["title"],
    episodeId: json["episode_id"],
    openingCrawl: json["opening_crawl"],
    director: json["director"],
    producer: json["producer"],
    releaseDate: json["release_date"],
    characters: json["characters"] == null ? [] : List<String>.from(json["characters"]!.map((x) => x)),
    planets: json["planets"] == null ? [] : List<String>.from(json["planets"]!.map((x) => x)),
    starships: json["starships"] == null ? [] : List<String>.from(json["starships"]!.map((x) => x)),
    vehicles: json["vehicles"] == null ? [] : List<String>.from(json["vehicles"]!.map((x) => x)),
    species: json["species"] == null ? [] : List<String>.from(json["species"]!.map((x) => x)),
    created: DateTime.parse(json["created"]),
    edited: DateTime.parse(json["edited"]),
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "episode_id": episodeId,
    "opening_crawl": openingCrawl,
    "director": director,
    "producer": producer,
    "release_date": releaseDate,
    "characters": characters == null ? [] : List<dynamic>.from(characters!.map((x) => x)),
    "planets": planets == null ? [] : List<dynamic>.from(planets!.map((x) => x)),
    "starships": starships == null ? [] : List<dynamic>.from(starships!.map((x) => x)),
    "vehicles": vehicles == null ? [] : List<dynamic>.from(vehicles!.map((x) => x)),
    "species": species == null ? [] : List<dynamic>.from(species!.map((x) => x)),
    "created": created?.toIso8601String(),
    "edited": edited?.toIso8601String(),
    "url": url,
  };
}
