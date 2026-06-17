import '../entities/match_entity.dart';
import '../entities/match_stats_entity.dart';

abstract class MatchesRepository {
  Future<List<MatchEntity>> getMatchesByDate(DateTime date);

  Future<MatchEntity> getMatchById(int id);

  Future<MatchDetailStats> getMatchStats(int id);
}
