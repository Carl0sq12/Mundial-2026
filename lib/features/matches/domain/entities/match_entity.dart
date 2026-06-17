class MatchEntity {
  final int id;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;
  final DateTime date;
  final String status;
  final String stage;
  final String? group;
  final String? venue;

  const MatchEntity({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.date,
    required this.status,
    required this.stage,
    this.group,
    this.venue,
  });

  String get scoreText {
    if (homeScore == null || awayScore == null) {
      return 'vs';
    }

    return '$homeScore - $awayScore';
  }
}
