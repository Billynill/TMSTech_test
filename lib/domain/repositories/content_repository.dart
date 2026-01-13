import '../models/character.dart';
import '../models/episode.dart';

abstract class ContentRepository {
  Future<Episode> getRandomEpisode();
  Future<List<Character>> getCharacters({int page = 1});
  Future<Character> getRandomCharacter();
}
