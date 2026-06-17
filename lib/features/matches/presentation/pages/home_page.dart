import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/utils/country_utils.dart';
import '../../../../core/utils/mock_data.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import '../../domain/usecases/get_matches_by_date.dart';
import '../widgets/match_card.dart';
import 'match_detail_page.dart';

class HomePage extends StatefulWidget {
  final GetMatchesByDate getMatchesByDate;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const HomePage({
    super.key,
    required this.getMatchesByDate,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static final DateTime firstDate = DateTime(2026, 6, 11);
  static final DateTime lastDate = DateTime(2026, 7, 19);

  late DateTime selectedDate;
  late Future<List<MatchEntity>> matchesFuture;

  @override
  void initState() {
    super.initState();
    selectedDate = _getValidInitialDate(DateTime.now());
    _loadMatches();
  }

  void _loadMatches() {
    matchesFuture = widget.getMatchesByDate(selectedDate);
  }

  DateTime _getValidInitialDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    if (normalizedDate.isBefore(firstDate)) {
      return firstDate;
    }
    if (normalizedDate.isAfter(lastDate)) {
      return lastDate;
    }
    return normalizedDate;
  }

  Future<void> _selectDate() async {
    final DateTime? newDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: 'Seleccionar fecha del Mundial',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1E1E2C),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1E1E2C),
            ),
          ),
          child: child!,
        );
      },
    );

    if (newDate == null || newDate == selectedDate) {
      return;
    }

    setState(() {
      selectedDate = newDate;
      _loadMatches();
    });
  }

  String _formatSelectedDate() {
    final day = selectedDate.day.toString().padLeft(2, '0');
    final month = selectedDate.month.toString().padLeft(2, '0');
    return '$day/$month/${selectedDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Mundial 2026',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E1E2C),
            fontSize: 16,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _selectDate,
            icon: const Icon(Icons.calendar_month, color: Color(0xFF1E1E2C)),
            tooltip: 'Seleccionar fecha',
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ajustes y configuración próximamente.'),
                ),
              );
            },
            icon: const Icon(Icons.settings_outlined, color: Color(0xFF1E1E2C)),
            tooltip: 'Ajustes',
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Matches',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E1E2C),
                  ),
                ),
                InkWell(
                  onTap: _selectDate,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_calendar,
                          size: 12,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatSelectedDate(),
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (ApiConstants.apiKey.isEmpty) ...[
            const SizedBox(height: 10),
            _buildQuickAccessMatches(),
            const SizedBox(height: 18),
          ] else
            const SizedBox(height: 12),

          Expanded(
            child: FutureBuilder<List<MatchEntity>>(
              future: matchesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF1E1E2C)),
                  );
                }

                if (snapshot.hasError) {
                  return _buildErrorView(snapshot.error);
                }

                final matches = snapshot.data ?? [];
                if (matches.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.sports_soccer,
                            size: 48,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            ApiConstants.apiKey.isEmpty
                                ? 'No hay partidos programados para esta fecha.'
                                : 'La API no devolvió partidos reales para esta fecha.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              color: Colors.grey[500],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return _buildMatchesList(matches);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchesList(List<MatchEntity> matches) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      itemCount: matches.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final match = matches[index];
        return MatchCard(
          match: match,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MatchDetailPage(
                  matchId: match.id,
                  match: match,
                  getMatchById: widget.getMatchById,
                  getMatchStats: widget.getMatchStats,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildQuickAccessMatches() {
    final quickMatchups = [
      {'home': 'Brasil', 'away': 'Alemania', 'label': 'BRA vs ALE', 'id': 2002},
      {
        'home': 'Estados Unidos',
        'away': 'México',
        'label': 'EE.UU. - MEX',
        'id': 2001,
      },
      {
        'home': 'España',
        'away': 'Argentina',
        'label': 'ESP vs ARG',
        'id': 2003,
      },
    ];

    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: quickMatchups.length,
        itemBuilder: (context, index) {
          final matchup = quickMatchups[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey[200]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () {
                  final mockMatch = MockData.getMatchById(matchup['id'] as int);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MatchDetailPage(
                        matchId: matchup['id'] as int,
                        match: mockMatch,
                        getMatchById: widget.getMatchById,
                        getMatchStats: widget.getMatchStats,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      CountryUtils.getFlagWidget(
                        matchup['home'] as String,
                        size: 24,
                      ),
                      const SizedBox(width: 4),
                      CountryUtils.getFlagWidget(
                        matchup['away'] as String,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        matchup['label'] as String,
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E1E2C),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorView(Object? error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
            const SizedBox(height: 12),
            Text(
              'Error al consultar partidos del servidor.',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              ApiConstants.apiKey.isEmpty
                  ? '$error'
                  : 'No se usarán partidos simulados mientras haya una API key configurada.\n$error',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                setState(() {
                  _loadMatches();
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF1E1E2C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
