import 'package:flutter/foundation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/mock_data.dart';
import '../../../../core/utils/real_matches_cache.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/entities/match_stats_entity.dart';
import '../../domain/repositories/matches_repository.dart';
import '../datasources/matches_remote_datasource.dart';

class MatchesRepositoryImpl implements MatchesRepository {
  final MatchesRemoteDataSource remoteDataSource;

  MatchesRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<MatchEntity>> getMatchesByDate(DateTime date) async {
    if (ApiConstants.apiKey.isEmpty) {
      return MockData.getMatchesByDate(date);
    }

    return remoteDataSource.getMatchesByDate(date);
  }

  @override
  Future<MatchEntity> getMatchById(int id) async {
    if (ApiConstants.apiKey.isEmpty) {
      return MockData.getMatchById(id);
    }

    return remoteDataSource.getMatchById(id);
  }

  @override
  Future<MatchDetailStats> getMatchStats(int id) async {
    if (ApiConstants.apiKey.isEmpty) {
      debugPrint('MATCH $id -> usando MockData');
      return MockData.getStatsForMatch(id);
    }

    MatchEntity match;

    try {
      match = await remoteDataSource.getMatchById(id);
    } catch (e) {
      debugPrint('ERROR getMatchById($id): $e');
      return _emptyStats();
    }

    debugPrint(
      'MATCH INFO => ${match.homeTeam} vs ${match.awayTeam} | '
      '${match.date.toIso8601String()} | status=${match.status}',
    );

    final cached = RealMatchesCache.getByTeamsAndDate(
      match.homeTeam,
      match.awayTeam,
      match.date,
    );

    debugPrint(
      'CACHE SEARCH => ${match.homeTeam}|${match.awayTeam}|'
      '${match.date.year}-${match.date.month.toString().padLeft(2, '0')}-${match.date.day.toString().padLeft(2, '0')}',
    );

    debugPrint('CACHE FOUND => ${cached != null}');

    if (cached != null) {
      debugPrint('USANDO CACHE LOCAL');
      return cached;
    }

    if (match.status == 'SCHEDULED') {
      debugPrint('PARTIDO PROGRAMADO - SIN STATS');
      return _emptyStats();
    }

    try {
      final apiStats = await remoteDataSource.getMatchStats(id);

      if (_hasRealStats(apiStats)) {
        debugPrint('USANDO STATS DE API');
        return apiStats;
      }

      debugPrint('API SIN STATS REALES');
      return _emptyStats();
    } catch (e) {
      debugPrint('ERROR getMatchStats($id): $e');
      return _emptyStats();
    }
  }

  bool _hasRealStats(MatchDetailStats stats) {
    return stats.homeShots > 0 ||
        stats.awayShots > 0 ||
        stats.homeFouls > 0 ||
        stats.awayFouls > 0 ||
        stats.timeline.isNotEmpty ||
        stats.homeLineup.isNotEmpty ||
        stats.awayLineup.isNotEmpty;
  }

  MatchDetailStats _emptyStats() => const MatchDetailStats(
        homePossession: 0.5,
        awayPossession: 0.5,
        homeShots: 0,
        awayShots: 0,
        homeFouls: 0,
        awayFouls: 0,
        homeLineup: [],
        awayLineup: [],
        timeline: [],
      );
}