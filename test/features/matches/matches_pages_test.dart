import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mundial_2026_app/features/matches/domain/entities/match_entity.dart';
import 'package:mundial_2026_app/features/matches/domain/entities/match_stats_entity.dart';
import 'package:mundial_2026_app/features/matches/domain/repositories/matches_repository.dart';
import 'package:mundial_2026_app/features/matches/domain/usecases/get_match_by_id.dart';
import 'package:mundial_2026_app/features/matches/domain/usecases/get_match_stats.dart';
import 'package:mundial_2026_app/features/matches/domain/usecases/get_matches_by_date.dart';
import 'package:mundial_2026_app/features/matches/presentation/pages/home_page.dart';

void main() {
  testWidgets('muestra una lista de partidos', (tester) async {
    await tester.pumpWidget(_testApp(matches: [_match]));
    await tester.pumpAndSettle();

    expect(find.text('Ecuador'), findsOneWidget);
    expect(find.text('Japón'), findsOneWidget);
    expect(find.text('2 - 1'), findsOneWidget);
    expect(find.text('Estadio Central'), findsOneWidget);
  });

  testWidgets('muestra el estado de lista vacía', (tester) async {
    await tester.pumpWidget(_testApp(matches: const []));
    await tester.pumpAndSettle();

    expect(
      find.text('No hay partidos programados para esta fecha.'),
      findsOneWidget,
    );
  });

  testWidgets('navega desde una tarjeta al detalle', (tester) async {
    await tester.pumpWidget(_testApp(matches: [_match]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    expect(find.text('Match Detail'), findsOneWidget);
    expect(find.text('Fase'), findsOneWidget);
    expect(find.text('Fase de Grupos'), findsOneWidget);
    expect(find.text('Estadio'), findsOneWidget);
    expect(find.text('Estadio Central'), findsOneWidget);
    expect(find.text('Grupo'), findsOneWidget);
    expect(find.text('Grupo E'), findsOneWidget);
    expect(find.text('Fecha y hora local'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    expect(find.text('Ecuador'), findsOneWidget);
    expect(find.text('15 Jun 2026'), findsNothing);
  });

  testWidgets('no muestra grupo cuando el partido no lo tiene', (tester) async {
    final matchWithoutGroup = MatchEntity(
      id: 102,
      homeTeam: 'Ecuador',
      awayTeam: 'Japón',
      homeScore: null,
      awayScore: null,
      date: DateTime.utc(2026, 7, 10, 18),
      status: 'SCHEDULED',
      stage: 'SEMI_FINALS',
      venue: 'Estadio Central',
    );

    await tester.pumpWidget(_testApp(matches: [matchWithoutGroup]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Grupo'), findsNothing);
    expect(find.text('Semifinales'), findsOneWidget);
  });

  testWidgets('partido programado oculta alineaciones ficticias', (
    tester,
  ) async {
    final scheduledMatch = MatchEntity(
      id: 103,
      homeTeam: 'Portugal',
      awayTeam: 'Italia',
      homeScore: null,
      awayScore: null,
      date: DateTime.utc(2026, 6, 17, 19),
      status: 'SCHEDULED',
      stage: 'GROUP_STAGE',
      group: 'GROUP_D',
      venue: 'AT&T Stadium',
    );

    await tester.pumpWidget(_testApp(matches: [scheduledMatch]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Portugal'));
    await tester.pumpAndSettle();

    expect(find.text('Alineaciones aún no disponibles'), findsOneWidget);
    expect(find.textContaining('Portero'), findsNothing);
  });

  testWidgets('estadísticas vacías no inventan porcentajes ni barras', (
    tester,
  ) async {
    await tester.pumpWidget(_testApp(matches: [_match]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Stats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stats'));
    await tester.pumpAndSettle();

    expect(find.text('Estadísticas aún no disponibles'), findsWidgets);
    expect(find.text('Tiros Totales'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('estadísticas disponibles se muestran con valores reales', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        matches: [_match],
        stats: const MatchDetailStats(
          homePossession: 0.62,
          awayPossession: 0.38,
          homeShots: 14,
          awayShots: 8,
          homeFouls: 9,
          awayFouls: 13,
          timeline: [],
          homeLineup: [],
          awayLineup: [],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ecuador'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Stats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stats'));
    await tester.pumpAndSettle();

    expect(find.text('Posesión'), findsOneWidget);
    expect(find.text('62%'), findsOneWidget);
    expect(find.text('38%'), findsOneWidget);
    expect(find.text('Tiros Totales'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('Faltas Cometidas'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.text('13'), findsOneWidget);
  });

  testWidgets('DatePicker usa únicamente el rango del Mundial', (tester) async {
    await tester.pumpWidget(_testApp(matches: const []));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Seleccionar fecha'));
    await tester.pumpAndSettle();

    final picker = tester.widget<DatePickerDialog>(
      find.byType(DatePickerDialog),
    );
    expect(picker.firstDate, DateTime(2026, 6, 11));
    expect(picker.lastDate, DateTime(2026, 7, 19));
  });
}

Widget _testApp({
  required List<MatchEntity> matches,
  MatchDetailStats stats = const MatchDetailStats(
    homePossession: 0.50,
    awayPossession: 0.50,
    homeShots: 0,
    awayShots: 0,
    homeFouls: 0,
    awayFouls: 0,
    timeline: [],
    homeLineup: [],
    awayLineup: [],
  ),
}) {
  final repository = _FakeMatchesRepository(matches, stats);

  return MaterialApp(
    home: HomePage(
      getMatchesByDate: GetMatchesByDate(repository),
      getMatchById: GetMatchById(repository),
      getMatchStats: GetMatchStats(repository),
    ),
  );
}

class _FakeMatchesRepository implements MatchesRepository {
  final List<MatchEntity> matches;
  final MatchDetailStats stats;

  _FakeMatchesRepository(this.matches, this.stats);

  @override
  Future<MatchEntity> getMatchById(int id) async {
    return matches.firstWhere((match) => match.id == id);
  }

  @override
  Future<List<MatchEntity>> getMatchesByDate(DateTime date) async => matches;

  @override
  Future<MatchDetailStats> getMatchStats(int id) async {
    return stats;
  }
}

final _match = MatchEntity(
  id: 101,
  homeTeam: 'Ecuador',
  awayTeam: 'Japón',
  homeScore: 2,
  awayScore: 1,
  date: DateTime.utc(2026, 6, 15, 18),
  status: 'FINISHED',
  stage: 'GROUP_STAGE',
  group: 'GROUP_E',
  venue: 'Estadio Central',
);
