import '../entities/match_entity.dart';
import '../repositories/matches_repository.dart';

class GetMatchById {
  final MatchesRepository repository;

  GetMatchById(this.repository);

  Future<MatchEntity> call(int id) {
    return repository.getMatchById(id);
  }
}
