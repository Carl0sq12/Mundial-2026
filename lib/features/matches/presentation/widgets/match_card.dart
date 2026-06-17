import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/country_utils.dart';
import '../../domain/entities/match_entity.dart';

class MatchCard extends StatelessWidget {
  final MatchEntity match;
  final VoidCallback onTap;

  const MatchCard({super.key, required this.match, required this.onTap});

  String _formatMatchTime(DateTime date) {
    return '${DateFormat('HH:mm').format(date.toLocal())} LT';
  }

  String _formatMatchDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    final isFinished = match.status == 'FINISHED' || match.status == 'IN_PLAY';
    final homeCrest = CountryUtils.getFlagWidget(match.homeTeam, size: 36);
    final awayCrest = CountryUtils.getFlagWidget(match.awayTeam, size: 36);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Column(
              children: [
                Row(
                  children: [
                    // Home Team
                    Expanded(
                      flex: 4,
                      child: Row(
                        children: [
                          homeCrest,
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              match.homeTeam,
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: const Color(0xFF1E1E2C),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Score or Time
                    Expanded(
                      flex: 3,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isFinished) ...[
                            Text(
                              '${match.homeScore ?? 0} - ${match.awayScore ?? 0}',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w800,
                                fontSize: 18,
                                color: const Color(0xFF1E1E2C),
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              match.status == 'IN_PLAY'
                                  ? 'En vivo'
                                  : 'Finalizado',
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: match.status == 'IN_PLAY'
                                    ? Colors.redAccent
                                    : Colors.grey[500],
                              ),
                            ),
                          ] else ...[
                            Text(
                              _formatMatchTime(match.date),
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: const Color(0xFF1E1E2C),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _formatMatchDate(match.date),
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                color: Colors.grey[500],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Away Team
                    Expanded(
                      flex: 4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Text(
                              match.awayTeam,
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: const Color(0xFF1E1E2C),
                              ),
                              textAlign: TextAlign.end,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 10),
                          awayCrest,
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: Color(0xFFF0F0F5)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.stadium_outlined,
                      size: 13,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        match.venue ?? match.stage,
                        style: GoogleFonts.outfit(
                          color: Colors.grey[500],
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
