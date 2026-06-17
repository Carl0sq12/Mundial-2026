class ApiConstants {
  static const baseUrl = 'https://apiv3.apifootball.com/';
  static const worldCupLeagueId = String.fromEnvironment(
    'FOOTBALL_LEAGUE_ID',
    defaultValue: '',
  );
  static const timezone = 'America/Guayaquil';

  static const apiKey = String.fromEnvironment('FOOTBALL_API_KEY');

  static String get maskedApiKey {
    if (apiKey.isEmpty) return 'NO CONFIGURADA';
    if (apiKey.length <= 8) return '***';
    return '${apiKey.substring(0, 4)}...${apiKey.substring(apiKey.length - 4)}';
  }
}
