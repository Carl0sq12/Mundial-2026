import 'package:flutter/material.dart';

import 'core/constants/api_constants.dart';
import 'core/network/dio_client.dart';
import 'features/matches/data/datasources/matches_remote_datasource.dart';
import 'features/matches/data/repositories/matches_repository_impl.dart';
import 'features/matches/domain/usecases/get_match_by_id.dart';
import 'features/matches/domain/usecases/get_match_stats.dart';
import 'features/matches/domain/usecases/get_matches_by_date.dart';
import 'features/matches/presentation/pages/main_navigation_page.dart';

void main() {
  if (ApiConstants.apiKey.isEmpty) {
    debugPrint(
      'ADVERTENCIA: FOOTBALL_API_KEY no fue configurada. Se usarán datos de simulación locales.',
    );
  } else {
    debugPrint(
      'apifootball configurada. Key cargada: ${ApiConstants.maskedApiKey}',
    );
  }

  final dio = DioClient.create();
  final remoteDataSource = MatchesRemoteDataSource(dio);
  final repository = MatchesRepositoryImpl(remoteDataSource);

  runApp(
    MundialApp(
      getMatchesByDate: GetMatchesByDate(repository),
      getMatchById: GetMatchById(repository),
      getMatchStats: GetMatchStats(repository),
    ),
  );
}

class MundialApp extends StatelessWidget {
  final GetMatchesByDate getMatchesByDate;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const MundialApp({
    super.key,
    required this.getMatchesByDate,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mundial 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E1E2C),
          primary: const Color(0xFF1E1E2C),
        ),
        useMaterial3: true,
      ),
      home: MainNavigationPage(
        getMatchesByDate: getMatchesByDate,
        getMatchById: getMatchById,
        getMatchStats: getMatchStats,
      ),
    );
  }
}
