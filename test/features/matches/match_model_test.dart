import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mundial_2026_app/core/utils/country_utils.dart';
import 'package:mundial_2026_app/features/matches/data/datasources/matches_remote_datasource.dart';
import 'package:mundial_2026_app/features/matches/data/models/match_model.dart';

void main() {
  group('MatchModel.fromJson', () {
    test('parsea un JSON completo de apifootball', () {
      final match = MatchModel.fromJson(_eventJson());

      expect(match.id, 101);
      expect(match.homeTeam, 'Ecuador');
      expect(match.awayTeam, 'Japón');
      expect(match.homeScore, 2);
      expect(match.awayScore, 1);
      expect(match.group, 'GROUP_E');
      expect(match.stage, 'GROUP_STAGE');
      expect(match.venue, 'Estadio Central, Quito');
      expect(match.status, 'FINISHED');
      expect(match.scoreText, '2 - 1');
    });

    test('acepta un grupo nulo', () {
      final match = MatchModel.fromJson(
        _eventJson(stageName: 'Semi-finals', round: ''),
      );

      expect(match.group, isNull);
      expect(match.stage, 'SEMI_FINALS');
    });

    test('muestra vs cuando el JSON no tiene marcador', () {
      final json = _eventJson(status: '', homeScore: '', awayScore: '');
      final match = MatchModel.fromJson(json);

      expect(match.homeScore, isNull);
      expect(match.awayScore, isNull);
      expect(match.status, 'SCHEDULED');
      expect(match.scoreText, 'vs');
    });
  });

  test('convierte un error HTTP en un mensaje descriptivo', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.reject(
            DioException(
              requestOptions: options,
              response: Response(requestOptions: options, statusCode: 503),
              type: DioExceptionType.badResponse,
            ),
          );
        },
      ),
    );

    final dataSource = MatchesRemoteDataSource(dio);

    await expectLater(
      dataSource.getMatchById(101),
      throwsA(
        predicate(
          (error) => error.toString() == 'La API respondió con error 503',
        ),
      ),
    );
  });

  test('convierte una respuesta inválida en un mensaje descriptivo', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(Response(requestOptions: options, data: 'inválido'));
        },
      ),
    );

    final dataSource = MatchesRemoteDataSource(dio);

    await expectLater(
      dataSource.getMatchesByDate(DateTime(2026, 6, 12)),
      throwsA(
        predicate(
          (error) =>
              error.toString() == 'La API devolvió una respuesta inválida',
        ),
      ),
    );
  });

  test('traduce nombres y resuelve banderas para variantes comunes', () {
    expect(CountryUtils.getSpanishName('Korea Republic'), 'Corea del Sur');
    expect(CountryUtils.getCountryCode('Korea Republic'), 'kr');
    expect(CountryUtils.getSpanishName('IR Iran'), 'Irán');
    expect(CountryUtils.getCountryCode('IR Iran'), 'ir');
    expect(CountryUtils.getSpanishName('USA'), 'Estados Unidos');
    expect(CountryUtils.getCountryCode('Estados Unidos'), 'us');
    expect(CountryUtils.getCountryCode('Brasil'), 'br');
  });

  test('parsea lista de partidos de apifootball', () async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.resolve(
            Response(requestOptions: options, data: [_eventJson()]),
          );
        },
      ),
    );

    final matches = await MatchesRemoteDataSource(
      dio,
    ).getMatchesByDate(DateTime(2026, 6, 15));

    expect(matches, hasLength(1));
    expect(matches.first.homeTeam, 'Ecuador');
  });

  test(
    'parsea estadísticas, alineaciones y cronología de apifootball',
    () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final action = options.queryParameters['action'];

            if (action == 'get_statistics') {
              handler.resolve(
                Response(
                  requestOptions: options,
                  data: {
                    '101': {
                      'statistics': [
                        {
                          'type': 'Ball Possession',
                          'home': '60%',
                          'away': '40%',
                        },
                        {'type': 'Shots Total', 'home': '12', 'away': '7'},
                        {'type': 'Fouls', 'home': '10', 'away': '15'},
                      ],
                    },
                  },
                ),
              );
              return;
            }

            if (action == 'get_lineups') {
              handler.resolve(
                Response(
                  requestOptions: options,
                  data: {
                    '101': {
                      'lineup': {
                        'home': {
                          'starting_lineups': [
                            {
                              'lineup_player': 'Arquero Local',
                              'lineup_number': '1',
                              'lineup_position': '1',
                            },
                          ],
                        },
                        'away': {
                          'starting_lineups': [
                            {
                              'lineup_player': 'Arquero Visitante',
                              'lineup_number': '12',
                              'lineup_position': '1',
                            },
                          ],
                        },
                      },
                    },
                  },
                ),
              );
              return;
            }

            handler.resolve(
              Response(requestOptions: options, data: [_eventJson()]),
            );
          },
        ),
      );

      final stats = await MatchesRemoteDataSource(dio).getMatchStats(101);

      expect(stats.homePossession, 0.6);
      expect(stats.awayPossession, 0.4);
      expect(stats.homeShots, 12);
      expect(stats.awayShots, 7);
      expect(stats.homeFouls, 10);
      expect(stats.awayFouls, 15);
      expect(stats.homeLineup, ['Arquero Local (GK) (#1)']);
      expect(stats.awayLineup, ['Arquero Visitante (GK) (#12)']);
      expect(stats.timeline.map((event) => event.type), [
        'goal',
        'yellow_card',
        'substitution',
      ]);
    },
  );
}

Map<String, dynamic> _eventJson({
  String stageName = 'Group E',
  String round = '1',
  String status = 'Finished',
  String homeScore = '2',
  String awayScore = '1',
}) {
  return {
    'match_id': '101',
    'country_name': 'World',
    'league_id': '999',
    'league_name': 'FIFA World Cup',
    'match_date': '2026-06-15',
    'match_status': status,
    'match_time': '18:00',
    'match_hometeam_name': 'Ecuador',
    'match_hometeam_score': homeScore,
    'match_awayteam_name': 'Japan',
    'match_awayteam_score': awayScore,
    'match_round': round,
    'match_stadium': 'Estadio Central, Quito',
    'stage_name': stageName,
    'goalscorer': [
      {
        'time': '20',
        'home_scorer': 'Delantero Local',
        'home_assist': 'Volante Local',
        'score': '1 - 0',
        'away_scorer': '',
        'away_assist': '',
      },
    ],
    'cards': [
      {
        'time': '35',
        'home_fault': '',
        'away_fault': 'Defensa Visitante',
        'card': 'yellow card',
      },
    ],
    'substitutions': {
      'home': [
        {'time': '70', 'substitution': 'Jugador A | Jugador B'},
      ],
      'away': [],
    },
    'statistics': [],
    'lineup': {},
  };
}
