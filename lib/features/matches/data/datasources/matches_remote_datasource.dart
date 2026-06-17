import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/dio_error_mapper.dart';
import '../../domain/entities/match_stats_entity.dart';
import '../models/match_model.dart';

class MatchesRemoteDataSource {
  final Dio dio;

  MatchesRemoteDataSource(this.dio);

  Future<List<MatchModel>> getMatchesByDate(DateTime date) async {
    try {
      final formattedDate = date.toIso8601String().split('T').first;
      final response = await dio.get(
        '',
        queryParameters: _query('get_events', {
          'from': formattedDate,
          'to': formattedDate,
          'timezone': ApiConstants.timezone,
          if (ApiConstants.worldCupLeagueId.isNotEmpty)
            'league_id': ApiConstants.worldCupLeagueId,
        }),
      );

      final events = _filterWorldCupEvents(_readListResponse(response.data));
      return events.map(MatchModel.fromJson).toList();
    } on DioException catch (error) {
      throw mapDioError(error);
    } on AppException {
      rethrow;
    } on Object {
      throw const AppException('La API devolvió una respuesta inválida');
    }
  }

  Future<MatchModel> getMatchById(int id) async {
    try {
      final response = await dio.get(
        '',
        queryParameters: _query('get_events', {
          'match_id': id,
          'timezone': ApiConstants.timezone,
        }),
      );

      final events = _readListResponse(response.data);
      if (events.isEmpty) {
        throw const AppException('La API devolvió una respuesta vacía');
      }

      return MatchModel.fromJson(events.first);
    } on DioException catch (error) {
      throw mapDioError(error);
    } on AppException {
      rethrow;
    } on Object {
      throw const AppException('La API devolvió una respuesta inválida');
    }
  }

  Future<MatchDetailStats> getMatchStats(int id) async {
    try {
      final eventFuture = dio.get(
        '',
        queryParameters: _query('get_events', {
          'match_id': id,
          'timezone': ApiConstants.timezone,
          'withPlayerStats': 1,
        }),
      );

      final statisticsFuture = dio
          .get('', queryParameters: _query('get_statistics', {'match_id': id}))
          .catchError((error) {
            debugPrint(
              'Error loading statistics for match $id from apifootball: $error',
            );
            return Response<dynamic>(
              requestOptions: RequestOptions(path: ''),
              data: const <String, dynamic>{},
            );
          });

      final lineupsFuture = dio
          .get('', queryParameters: _query('get_lineups', {'match_id': id}))
          .catchError((error) {
            debugPrint(
              'Error loading lineups for match $id from apifootball: $error',
            );
            return Response<dynamic>(
              requestOptions: RequestOptions(path: ''),
              data: const <String, dynamic>{},
            );
          });

      final results = await Future.wait([
        eventFuture,
        statisticsFuture,
        lineupsFuture,
      ]);

      final events = _readListResponse(results[0].data);
      if (events.isEmpty) return _emptyStats();

      final event = events.first;
      final statistics = _readStatistics(event, results[1].data, id);
      final lineup = _readLineup(event, results[2].data, id);

      return MatchDetailStats(
        homePossession: _parsePercent(
          _statValue(statistics, const ['Ball Possession'], 'home'),
          fallback: 0.5,
        ),
        awayPossession: _parsePercent(
          _statValue(statistics, const ['Ball Possession'], 'away'),
          fallback: 0.5,
        ),
        homeShots: _firstStatInt(statistics, const [
          'Shots Total',
          'Shots On Goal',
          'On Target',
        ], 'home'),
        awayShots: _firstStatInt(statistics, const [
          'Shots Total',
          'Shots On Goal',
          'On Target',
        ], 'away'),
        homeFouls: _parseInt(_statValue(statistics, const ['Fouls'], 'home')),
        awayFouls: _parseInt(_statValue(statistics, const ['Fouls'], 'away')),
        timeline: _parseTimeline(event),
        homeLineup: _parseLineup(lineup, 'home'),
        awayLineup: _parseLineup(lineup, 'away'),
      );
    } on DioException catch (error) {
      throw mapDioError(error);
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw AppException('Error al analizar estadísticas: $error');
    }
  }

  Map<String, Object?> _query(String action, Map<String, Object?> params) {
    return {'action': action, 'APIkey': ApiConstants.apiKey, ...params};
  }

  List<Map<String, dynamic>> _readListResponse(Object? data) {
    final error = _extractError(data);
    if (error != null) {
      if (_isEmptyEventsMessage(error)) return const [];
      throw AppException('La API respondió con error: $error');
    }

    if (data is! List) {
      throw const AppException('La API devolvió una respuesta inválida');
    }

    return data.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }

  List<Map<String, dynamic>> _filterWorldCupEvents(
    List<Map<String, dynamic>> events,
  ) {
    if (ApiConstants.worldCupLeagueId.isNotEmpty) return events;

    return events.where((event) {
      final leagueName = event['league_name']?.toString().toLowerCase() ?? '';
      return leagueName.contains('world cup') ||
          leagueName.contains('fifa world');
    }).toList();
  }

  String? _extractError(Object? data) {
    if (data is Map) {
      final error = data['error'] ?? data['message'];
      final text = error?.toString().trim();
      return text == null || text.isEmpty ? null : text;
    }

    if (data is List && data.length == 1 && data.first is Map) {
      final item = Map<String, dynamic>.from(data.first as Map);
      final error = item['error'] ?? item['message'];
      final text = error?.toString().trim();
      return text == null || text.isEmpty ? null : text;
    }

    return null;
  }

  bool _isEmptyEventsMessage(String error) {
    final normalized = error.toLowerCase();
    return normalized.contains('no event') ||
        normalized.contains('no match') ||
        normalized.contains('not found');
  }

  List<Map<String, dynamic>> _readStatistics(
    Map<String, dynamic> event,
    Object? statisticsData,
    int matchId,
  ) {
    final embeddedStatistics = event['statistics'];
    if (embeddedStatistics is List && embeddedStatistics.isNotEmpty) {
      return embeddedStatistics
          .whereType<Map>()
          .map(Map<String, dynamic>.from)
          .toList();
    }

    final keyed = _readKeyedResponse(statisticsData, matchId);
    final statistics = keyed['statistics'];
    if (statistics is! List) return const [];

    return statistics.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }

  Map<String, dynamic> _readLineup(
    Map<String, dynamic> event,
    Object? lineupsData,
    int matchId,
  ) {
    final embeddedLineup = event['lineup'];
    if (embeddedLineup is Map && embeddedLineup.isNotEmpty) {
      return Map<String, dynamic>.from(embeddedLineup);
    }

    final keyed = _readKeyedResponse(lineupsData, matchId);
    final lineup = keyed['lineup'];
    if (lineup is! Map) return const {};

    return Map<String, dynamic>.from(lineup);
  }

  Map<String, dynamic> _readKeyedResponse(Object? data, int matchId) {
    final error = _extractError(data);
    if (error != null) return const {};

    if (data is! Map) return const {};
    final body = Map<String, dynamic>.from(data);
    final byMatchId = body[matchId.toString()];
    if (byMatchId is Map) return Map<String, dynamic>.from(byMatchId);

    for (final value in body.values) {
      if (value is Map) return Map<String, dynamic>.from(value);
    }
    return const {};
  }

  Object? _statValue(
    List<Map<String, dynamic>> statistics,
    List<String> names,
    String side,
  ) {
    final normalizedNames = names.map(_normalizeStatName).toSet();

    for (final item in statistics) {
      final type = _normalizeStatName(item['type']?.toString() ?? '');
      if (normalizedNames.contains(type)) return item[side];
    }

    return null;
  }

  int _firstStatInt(
    List<Map<String, dynamic>> statistics,
    List<String> names,
    String side,
  ) {
    for (final name in names) {
      final value = _parseInt(_statValue(statistics, [name], side));
      if (value > 0) return value;
    }
    return 0;
  }

  String _normalizeStatName(String value) {
    return value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  List<String> _parseLineup(Map<String, dynamic> lineup, String side) {
    final teamLineup = lineup[side];
    if (teamLineup is! Map) return const [];

    final startingLineups = teamLineup['starting_lineups'];
    if (startingLineups is! List) return const [];

    return startingLineups
        .whereType<Map>()
        .map((entry) {
          final name = entry['lineup_player']?.toString().trim() ?? '';
          if (name.isEmpty) return '';

          final number = entry['lineup_number']?.toString().trim();
          final position = _positionLabel(
            entry['lineup_position']?.toString() ?? '',
          );
          final numberLabel = number == null || number.isEmpty
              ? ''
              : ' (#$number)';

          return '$name$position$numberLabel';
        })
        .where((player) => player.isNotEmpty)
        .toList();
  }

  List<TimelineEvent> _parseTimeline(Map<String, dynamic> event) {
    final timeline = <TimelineEvent>[
      ..._parseGoals(event),
      ..._parseCards(event),
      ..._parseSubstitutions(event, 'home'),
      ..._parseSubstitutions(event, 'away'),
    ];

    timeline.sort((a, b) => a.minute.compareTo(b.minute));
    return timeline;
  }

  List<TimelineEvent> _parseGoals(Map<String, dynamic> event) {
    final goals = event['goalscorer'];
    if (goals is! List) return const [];

    final homeTeam = event['match_hometeam_name']?.toString() ?? '';
    final awayTeam = event['match_awayteam_name']?.toString() ?? '';

    return goals.whereType<Map>().map((goal) {
      final homeScorer = goal['home_scorer']?.toString().trim() ?? '';
      final awayScorer = goal['away_scorer']?.toString().trim() ?? '';
      final homeAssist = goal['home_assist']?.toString().trim() ?? '';
      final awayAssist = goal['away_assist']?.toString().trim() ?? '';
      final isHomeGoal = homeScorer.isNotEmpty;
      final player = isHomeGoal ? homeScorer : awayScorer;
      final assist = isHomeGoal ? homeAssist : awayAssist;
      final score = goal['score']?.toString().trim() ?? '';

      return TimelineEvent(
        minute: _parseInt(goal['time']),
        type: 'goal',
        player: player,
        team: isHomeGoal ? homeTeam : awayTeam,
        description:
            'Gol de $player${assist.isNotEmpty ? ' asistido por $assist' : ''}${score.isNotEmpty ? ' ($score)' : ''}',
      );
    }).toList();
  }

  List<TimelineEvent> _parseCards(Map<String, dynamic> event) {
    final cards = event['cards'];
    if (cards is! List) return const [];

    final homeTeam = event['match_hometeam_name']?.toString() ?? '';
    final awayTeam = event['match_awayteam_name']?.toString() ?? '';

    return cards.whereType<Map>().map((card) {
      final homeFault = card['home_fault']?.toString().trim() ?? '';
      final awayFault = card['away_fault']?.toString().trim() ?? '';
      final cardText = card['card']?.toString().toLowerCase() ?? '';
      final isHomeCard = homeFault.isNotEmpty;
      final player = isHomeCard ? homeFault : awayFault;
      final isRed = cardText.contains('red');

      return TimelineEvent(
        minute: _parseInt(card['time']),
        type: isRed ? 'red_card' : 'yellow_card',
        player: player,
        team: isHomeCard ? homeTeam : awayTeam,
        description: isRed
            ? 'Tarjeta roja para $player'
            : 'Tarjeta amarilla para $player',
      );
    }).toList();
  }

  List<TimelineEvent> _parseSubstitutions(
    Map<String, dynamic> event,
    String side,
  ) {
    final substitutions = event['substitutions'];
    if (substitutions is! Map) return const [];

    final sideSubstitutions = substitutions[side];
    if (sideSubstitutions is! List) return const [];

    final team = side == 'home'
        ? event['match_hometeam_name']?.toString() ?? ''
        : event['match_awayteam_name']?.toString() ?? '';

    return sideSubstitutions.whereType<Map>().map((substitution) {
      final value = substitution['substitution']?.toString().trim() ?? '';

      return TimelineEvent(
        minute: _parseInt(substitution['time']),
        type: 'substitution',
        player: value,
        team: team,
        description: 'Cambio: $value',
      );
    }).toList();
  }

  int _parseInt(Object? value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString().replaceAll(RegExp(r'[^0-9\-]'), '')) ??
        0;
  }

  double _parsePercent(Object? value, {required double fallback}) {
    if (value == null) return fallback;
    final parsed = double.tryParse(value.toString().replaceAll('%', '').trim());
    if (parsed == null) return fallback;
    return parsed > 1 ? parsed / 100 : parsed;
  }

  String _positionLabel(String position) {
    final parsedPosition = int.tryParse(position);
    if (parsedPosition == null) return '';
    if (parsedPosition == 1) return ' (GK)';
    if (parsedPosition >= 2 && parsedPosition <= 5) return ' (DEF)';
    if (parsedPosition >= 6 && parsedPosition <= 8) return ' (MID)';
    if (parsedPosition >= 9 && parsedPosition <= 11) return ' (FWD)';
    return '';
  }

  MatchDetailStats _emptyStats() {
    return const MatchDetailStats(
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
}
