import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/country_utils.dart';
import '../../../../core/utils/mock_data.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/entities/match_stats_entity.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import '../widgets/concentric_rings_stats.dart';

class MatchDetailPage extends StatefulWidget {
  final int matchId;
  final MatchEntity? match;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const MatchDetailPage({
    super.key,
    required this.matchId,
    this.match,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  State<MatchDetailPage> createState() => _MatchDetailPageState();
}

class _MatchDetailPageState extends State<MatchDetailPage> {
  late Future<MatchEntity> matchFuture;
  late Future<MatchDetailStats> statsFuture;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadMatchDetail();
  }

  void _loadMatchDetail() {
    if (widget.match != null) {
      matchFuture = Future.value(widget.match!);
    } else {
      matchFuture = widget.getMatchById(widget.matchId).catchError((error) {
        debugPrint('Error loading match details from API: $error');
        if (ApiConstants.apiKey.isEmpty || widget.matchId >= 2000) {
          return MockData.getMatchById(widget.matchId);
        }
        throw error;
      });
    }

    statsFuture = widget.getMatchStats(widget.matchId).catchError((error) {
      debugPrint('Error loading match stats from API: $error');
      if (ApiConstants.apiKey.isEmpty || widget.matchId >= 2000) {
        return MockData.getStatsForMatch(widget.matchId);
      }
      return const MatchDetailStats(
        homePossession: 0.5,
        awayPossession: 0.5,
        homeShots: 0,
        awayShots: 0,
        homeFouls: 0,
        awayFouls: 0,
        timeline: [],
        homeLineup: [],
        awayLineup: [],
      );
    });
  }

  String _formatMatchDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date.toLocal());
  }

  String _formatMatchTime(DateTime date) {
    return DateFormat('HH:mm').format(date.toLocal());
  }

  String _formatLocalDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy HH:mm').format(date.toLocal());
  }

  String _formatStage(String stage) {
    switch (stage.toUpperCase()) {
      case 'GROUP_STAGE':
        return 'Fase de Grupos';
      case 'LAST_16':
      case 'ROUND_OF_16':
        return 'Octavos de Final';
      case 'QUARTER_FINALS':
        return 'Cuartos de Final';
      case 'SEMI_FINALS':
        return 'Semifinales';
      case 'THIRD_PLACE':
        return 'Tercer Puesto';
      case 'FINAL':
        return 'Final';
      default:
        return stage;
    }
  }

  String _formatGroup(String? group) {
    if (group == null) return '';
    if (group.toUpperCase().startsWith('GROUP_')) {
      return 'Grupo ${group.substring(6)}';
    }
    return group;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<MatchEntity>(
        future: matchFuture,
        builder: (context, matchSnapshot) {
          if (matchSnapshot.connectionState == ConnectionState.waiting) {
            return Container(
              color: const Color(0xFF131324),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            );
          }

          if (matchSnapshot.hasError) {
            if (ApiConstants.apiKey.isNotEmpty && widget.matchId < 2000) {
              return _buildFatalError(matchSnapshot.error);
            }
            final mockMatch = MockData.getMatchById(widget.matchId);
            return _buildStatsFutureWrapper(mockMatch);
          }

          final match = matchSnapshot.data;
          if (match == null) {
            return Container(
              color: const Color(0xFF131324),
              child: Center(
                child: Text(
                  'No se encontró información del partido',
                  style: GoogleFonts.outfit(color: Colors.white),
                ),
              ),
            );
          }

          return _buildStatsFutureWrapper(match);
        },
      ),
    );
  }

  Widget _buildStatsFutureWrapper(MatchEntity match) {
  return FutureBuilder<MatchDetailStats>(
    future: widget.getMatchStats(match.id),
    builder: (context, statsSnapshot) {
      if (statsSnapshot.connectionState == ConnectionState.waiting) {
        return Container(
          color: const Color(0xFF131324),
          child: const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
        );
      }

      if (statsSnapshot.hasError) {
        debugPrint(
          'Error loading stats for match ${match.id}: '
          '${statsSnapshot.error}',
        );
      }

      final stats =
          statsSnapshot.data ?? MockData.getStatsForMatch(match.id);

      return _buildDetailContent(match, stats);
    },
  );
}

  Widget _buildFatalError(Object? error) {
    return Container(
      color: const Color(0xFF131324),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.redAccent,
                  size: 44,
                ),
                const SizedBox(height: 16),
                Text(
                  'No se pudo cargar el detalle real del partido',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'La app no usará datos simulados mientras haya una API key configurada.\n$error',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Volver'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailContent(MatchEntity match, MatchDetailStats stats) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF12121E), Color(0xFF1A1A2E), Color(0xFF10101C)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  Text(
                    'Match Detail',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    if ((match.status == 'FINISHED' ||
                            match.status == 'IN_PLAY') &&
                        _hasNumericStats(stats)) ...[
                      ConcentricRingsStats(
                        homeTeam: match.homeTeam,
                        awayTeam: match.awayTeam,
                        possession: stats.homePossession,
                        shotsOnTarget: (stats.homeShots + stats.awayShots) > 0
                            ? stats.homeShots /
                                  (stats.homeShots + stats.awayShots)
                            : 0.5,
                        fouls: (stats.homeFouls + stats.awayFouls) > 0
                            ? stats.homeFouls /
                                  (stats.homeFouls + stats.awayFouls)
                            : 0.5,
                      ),
                      const SizedBox(height: 24),
                    ] else if (match.status == 'FINISHED' ||
                        match.status == 'IN_PLAY') ...[
                      _buildStatsUnavailableCard(
                        title: 'Estadísticas aún no disponibles',
                        description:
                            'La API no devolvió estadísticas oficiales para este partido. Se muestra el detalle del encuentro sin inventar datos.',
                        icon: Icons.bar_chart_rounded,
                      ),
                      const SizedBox(height: 24),
                    ] else ...[
                      _buildPreviewHeader(match),
                      const SizedBox(height: 24),
                    ],

                    // Teams, score and match info
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // Home
                        Column(
                          children: [
                            CountryUtils.getFlagWidget(
                              match.homeTeam,
                              size: 54,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              match.homeTeam,
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Local',
                              style: GoogleFonts.outfit(
                                color: Colors.white38,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),

                        // Center info
                        Column(
                          children: [
                            Text(
                              match.homeScore != null
                                  ? '${match.homeScore} - ${match.awayScore}'
                                  : 'vs',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildInfoChip(
                                  label: 'Fecha local',
                                  value: _formatMatchDate(match.date),
                                ),
                                const SizedBox(width: 8),
                                _buildInfoChip(
                                  label: 'Hora local',
                                  value: _formatMatchTime(match.date),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Away
                        Column(
                          children: [
                            CountryUtils.getFlagWidget(
                              match.awayTeam,
                              size: 54,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              match.awayTeam,
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Visitante',
                              style: GoogleFonts.outfit(
                                color: Colors.white38,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    _buildMatchInfoCards(match),
                    const SizedBox(height: 32),

                    if (match.status == 'FINISHED' ||
                        match.status == 'IN_PLAY') ...[
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.05),
                          ),
                        ),
                        child: Row(
                          children: [
                            _buildTabItem(0, 'Timeline'),
                            _buildTabItem(1, 'Lineups'),
                            _buildTabItem(2, 'Stats'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildActiveTabContent(match, stats),
                    ] else ...[
                      _buildScheduledMatchLineupPreview(match),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip({required String label, required String value}) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.outfit(color: Colors.white38, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildMatchInfoCards(MatchEntity match) {
    final items = <Widget>[
      _buildDetailInfoCard(
        icon: Icons.stadium_outlined,
        label: 'Estadio',
        value: match.venue?.isNotEmpty == true ? match.venue! : 'No disponible',
      ),
      _buildDetailInfoCard(
        icon: Icons.emoji_events_outlined,
        label: 'Fase',
        value: _formatStage(match.stage),
      ),
      if (match.group != null && match.group!.isNotEmpty)
        _buildDetailInfoCard(
          icon: Icons.groups_outlined,
          label: 'Grupo',
          value: _formatGroup(match.group),
        ),
      _buildDetailInfoCard(
        icon: Icons.schedule_outlined,
        label: 'Fecha y hora local',
        value: _formatLocalDateTime(match.date),
      ),
    ];

    return Column(
      children: [
        for (final item in items) ...[item, const SizedBox(height: 10)],
      ],
    );
  }

  Widget _buildDetailInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.cyanAccent, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.outfit(
                    color: Colors.white38,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(int index, String title) {
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: isSelected ? const Color(0xFF1E1E2C) : Colors.white60,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveTabContent(MatchEntity match, MatchDetailStats stats) {
    final isFinishedOrLive =
        match.status == 'FINISHED' || match.status == 'IN_PLAY';
    if (!isFinishedOrLive) return _buildPreviewTabContent(match);

    switch (_selectedTabIndex) {
      case 0:
        return _buildTimelineTab(stats);
      case 1:
        return _buildLineupsTab(stats);
      case 2:
        return _buildStatsTab(match, stats);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPreviewTabContent(MatchEntity match) {
    String title = '';
    String description = '';
    IconData icon = Icons.info_outline;
    Color color = Colors.cyanAccent;

    switch (_selectedTabIndex) {
      case 0:
        title = 'Cronología no disponible';
        description =
            'El partido aún no ha comenzado. El minuto a minuto estará disponible en cuanto inicie el encuentro.';
        icon = Icons.history_toggle_off_rounded;
        color = Colors.amberAccent;
        break;
      case 1:
        title = 'Alineaciones sin confirmar';
        description =
            'Las alineaciones oficiales se confirmarán aproximadamente una hora antes del inicio del partido.';
        icon = Icons.people_outline_rounded;
        color = Colors.cyanAccent;
        break;
      case 2:
        title = 'Sin estadísticas todavía';
        description =
            'Las estadísticas se registrarán e irán actualizando en vivo durante el partido.';
        icon = Icons.bar_chart_rounded;
        color = Colors.pinkAccent;
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 36),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: GoogleFonts.outfit(
              color: Colors.white60,
              fontSize: 13,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewHeader(MatchEntity match) {
    return Container(
      width: double.infinity,
      height: 180,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1F2937).withValues(alpha: 0.4),
            const Color(0xFF111827).withValues(alpha: 0.6),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Icon(
              Icons.stadium,
              size: 150,
              color: Colors.white.withValues(alpha: 0.03),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.cyanAccent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.cyanAccent.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.upcoming,
                        color: Colors.cyanAccent,
                        size: 12,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'PARTIDO PROGRAMADO',
                        style: GoogleFonts.outfit(
                          color: Colors.cyanAccent,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Previa del Duelo',
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Prepárate para el enfrentamiento entre ${match.homeTeam} y ${match.awayTeam}.',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduledMatchLineupPreview(MatchEntity match) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Alineaciones aún no disponibles',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Por confirmar',
                style: GoogleFonts.outfit(
                  color: Colors.white60,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.only(top: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.info_outline,
                color: Colors.cyanAccent,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'El partido aún no ha comenzado. Las alineaciones oficiales se confirmarán aproximadamente una hora antes del pitazo inicial.',
                  style: GoogleFonts.outfit(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineTab(MatchDetailStats stats) {
    if (stats.timeline.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Text(
            'No hay eventos registrados en este partido',
            style: GoogleFonts.outfit(
              color: Colors.white38,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Timeline',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(
              Icons.history,
              color: Colors.white.withValues(alpha: 0.6),
              size: 18,
            ),
          ],
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.timeline.length,
          itemBuilder: (context, index) {
            final event = stats.timeline[index];
            final isLast = index == stats.timeline.length - 1;

            IconData eventIcon;
            Color eventColor;
            switch (event.type) {
              case 'goal':
                eventIcon = Icons.sports_soccer;
                eventColor = Colors.greenAccent;
                break;
              case 'yellow_card':
                eventIcon = Icons.square;
                eventColor = Colors.yellowAccent;
                break;
              case 'red_card':
                eventIcon = Icons.square;
                eventColor = Colors.redAccent;
                break;
              case 'substitution':
                eventIcon = Icons.swap_horiz;
                eventColor = Colors.cyanAccent;
                break;
              default:
                eventIcon = Icons.info_outline;
                eventColor = Colors.white54;
            }

            return IntrinsicHeight(
              child: Row(
                children: [
                  Column(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: eventColor.withValues(alpha: 0.2),
                          border: Border.all(color: eventColor, width: 1.5),
                        ),
                        child: Center(
                          child: Icon(eventIcon, size: 10, color: eventColor),
                        ),
                      ),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 2,
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "${event.minute}'",
                                style: GoogleFonts.outfit(
                                  color: eventColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: 8),
                              if (event.player.isNotEmpty)
                                Text(
                                  event.player,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            event.description,
                            style: GoogleFonts.outfit(
                              color: Colors.white60,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildLineupsTab(MatchDetailStats stats) {
    if (stats.homeLineup.isEmpty && stats.awayLineup.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Text(
            'Alineaciones aún no disponibles',
            style: GoogleFonts.outfit(
              color: Colors.white38,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Alineación Local',
                style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...stats.homeLineup.map(
                (player) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.person, size: 14, color: Colors.cyan[200]),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          player,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Alineación Visitante',
                style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...stats.awayLineup.map(
                (player) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.person, size: 14, color: Colors.pink[200]),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          player,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsTab(MatchEntity match, MatchDetailStats stats) {
    if (!_hasNumericStats(stats)) {
      return _buildStatsUnavailableCard(
        title: 'Estadísticas aún no disponibles',
        description:
            'Este partido no tiene posesión, tiros o faltas oficiales disponibles en la API todavía.',
        icon: Icons.query_stats_rounded,
      );
    }

    final totalShots = stats.homeShots + stats.awayShots;
    final homeShotsPercent = totalShots > 0
        ? stats.homeShots / totalShots
        : 0.5;
    final awayShotsPercent = totalShots > 0
        ? stats.awayShots / totalShots
        : 0.5;

    final totalFouls = stats.homeFouls + stats.awayFouls;
    final homeFoulsPercent = totalFouls > 0
        ? stats.homeFouls / totalFouls
        : 0.5;
    final awayFoulsPercent = totalFouls > 0
        ? stats.awayFouls / totalFouls
        : 0.5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detalle de Estadísticas',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _buildStatRow(
          'Posesión',
          '${(stats.homePossession * 100).toInt()}%',
          _safePercent(stats.homePossession),
          '${(stats.awayPossession * 100).toInt()}%',
          _safePercent(stats.awayPossession),
        ),
        _buildStatRow(
          'Tiros Totales',
          '${stats.homeShots}',
          homeShotsPercent,
          '${stats.awayShots}',
          awayShotsPercent,
        ),
        _buildStatRow(
          'Faltas Cometidas',
          '${stats.homeFouls}',
          homeFoulsPercent,
          '${stats.awayFouls}',
          awayFoulsPercent,
        ),
      ],
    );
  }

  Widget _buildStatsUnavailableCard({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.cyanAccent, size: 34),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: Colors.white60,
              fontSize: 12,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  bool _hasNumericStats(MatchDetailStats stats) {
    return stats.homeShots > 0 ||
        stats.awayShots > 0 ||
        stats.homeFouls > 0 ||
        stats.awayFouls > 0 ||
        stats.homePossession != 0.5 ||
        stats.awayPossession != 0.5;
  }

  double _safePercent(double value) {
    if (value.isNaN || value.isInfinite) return 0.5;
    return value.clamp(0.0, 1.0);
  }

  Widget _buildStatRow(
    String label,
    String homeVal,
    double homePercent,
    String awayVal,
    double awayPercent,
  ) {
    final safeHomePercent = _safePercent(homePercent);
    final safeAwayPercent = _safePercent(awayPercent);
    final homeFlex = (safeHomePercent * 100).round().clamp(1, 100);
    final awayFlex = (safeAwayPercent * 100).round().clamp(1, 100);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                homeVal,
                style: GoogleFonts.outfit(
                  color: Colors.cyan[300],
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
              ),
              Text(
                awayVal,
                style: GoogleFonts.outfit(
                  color: Colors.pink[300],
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: homeFlex,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.cyan[300],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(3),
                      bottomLeft: Radius.circular(3),
                    ),
                  ),
                ),
              ),
              Container(width: 2, height: 6, color: Colors.white24),
              Expanded(
                flex: awayFlex,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.pink[300],
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(3),
                      bottomRight: Radius.circular(3),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
