import '../entities/match_stats_entity.dart';
import '../repositories/matches_repository.dart';

class GetMatchStats {
  final MatchesRepository repository;

  GetMatchStats(this.repository);

  Future<MatchDetailStats> call(int id) {
    return repository.getMatchStats(id);
  }
}
