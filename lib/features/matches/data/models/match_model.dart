import '../../../../core/utils/country_utils.dart';
import '../../domain/entities/match_entity.dart';

class MatchModel extends MatchEntity {
  const MatchModel({
    required super.id,
    required super.homeTeam,
    required super.awayTeam,
    required super.homeScore,
    required super.awayScore,
    required super.date,
    required super.status,
    required super.stage,
    super.group,
    super.venue,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    final stageName = json['stage_name']?.toString() ?? '';
    final round = json['match_round']?.toString() ?? '';

    return MatchModel(
      id: _toInt(json['match_id']),
      homeTeam: CountryUtils.getSpanishName(
        json['match_hometeam_name']?.toString() ?? '',
      ),
      awayTeam: CountryUtils.getSpanishName(
        json['match_awayteam_name']?.toString() ?? '',
      ),
      homeScore: _nullableInt(json['match_hometeam_score']),
      awayScore: _nullableInt(json['match_awayteam_score']),
      date: _parseDateTime(
        json['match_date']?.toString(),
        json['match_time']?.toString(),
      ),
      status: _mapStatus(json['match_status']?.toString()),
      stage: _mapStage(stageName, round),
      group: _parseGroup(stageName, round),
      venue: _emptyToNull(json['match_stadium']?.toString()),
    );
  }

  static int _toInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static int? _nullableInt(Object? value) {
    if (value == null) return null;
    if (value is int) return value;
    final text = value.toString().trim();
    if (text.isEmpty || text == '-' || text.toLowerCase() == 'null') {
      return null;
    }
    return int.tryParse(text);
  }

  static DateTime _parseDateTime(String? date, String? time) {
    if (date == null || date.trim().isEmpty) return DateTime.now();

    final dateParts = date.split('-').map(int.tryParse).toList();
    if (dateParts.length != 3 || dateParts.any((part) => part == null)) {
      return DateTime.now();
    }

    final cleanTime = time?.trim();
    final timeParts = cleanTime == null || cleanTime.isEmpty
        ? const <int>[0, 0]
        : cleanTime.split(':').map((part) => int.tryParse(part) ?? 0).toList();

    return DateTime(
      dateParts[0]!,
      dateParts[1]!,
      dateParts[2]!,
      timeParts.isNotEmpty ? timeParts[0] : 0,
      timeParts.length > 1 ? timeParts[1] : 0,
    );
  }

  static String? _emptyToNull(String? value) {
    final cleanValue = value?.trim();
    return cleanValue == null || cleanValue.isEmpty ? null : cleanValue;
  }

  static String _mapStage(String stageName, String round) {
    final combined = '$stageName $round'.trim();
    final normalized = combined.toLowerCase();
    if (normalized.contains('group')) return 'GROUP_STAGE';
    if (normalized.contains('round of 16') ||
        normalized.contains('last 16') ||
        normalized.contains('1/8')) {
      return 'ROUND_OF_16';
    }
    if (normalized.contains('quarter') || normalized.contains('1/4')) {
      return 'QUARTER_FINALS';
    }
    if (normalized.contains('semi') || normalized.contains('1/2')) {
      return 'SEMI_FINALS';
    }
    if (normalized.contains('third')) return 'THIRD_PLACE';
    if (normalized.contains('final')) return 'FINAL';
    return combined.isEmpty ? 'GROUP_STAGE' : combined;
  }

  static String? _parseGroup(String stageName, String round) {
    final combined = '$stageName $round';
    final groupMatch = RegExp(
      r'\bgroup\s+([a-h])\b',
      caseSensitive: false,
    ).firstMatch(combined);
    if (groupMatch != null) {
      return 'GROUP_${groupMatch.group(1)!.toUpperCase()}';
    }
    return null;
  }

  static String _mapStatus(String? status) {
    final normalized = status?.trim().toLowerCase() ?? '';

    if (normalized.contains('finished') ||
        normalized.contains('after et') ||
        normalized.contains('after pen') ||
        normalized.contains('awarded')) {
      return 'FINISHED';
    }

    if (normalized.contains('half time') ||
        normalized.contains('live') ||
        RegExp(r"^\d+'$").hasMatch(normalized)) {
      return 'IN_PLAY';
    }

    return 'SCHEDULED';
  }
}
