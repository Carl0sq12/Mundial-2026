class TimelineEvent {
  final int minute;
  final String
  type; // 'goal', 'yellow_card', 'red_card', 'substitution', 'info'
  final String player;
  final String team;
  final String description;

  const TimelineEvent({
    required this.minute,
    required this.type,
    required this.player,
    required this.team,
    required this.description,
  });
}

class MatchDetailStats {
  final double homePossession;
  final double awayPossession;
  final int homeShots;
  final int awayShots;
  final int homeFouls;
  final int awayFouls;
  final List<TimelineEvent> timeline;
  final List<String> homeLineup;
  final List<String> awayLineup;

  const MatchDetailStats({
    required this.homePossession,
    required this.awayPossession,
    required this.homeShots,
    required this.awayShots,
    required this.homeFouls,
    required this.awayFouls,
    required this.timeline,
    required this.homeLineup,
    required this.awayLineup,
  });
}
